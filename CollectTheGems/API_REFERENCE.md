# API Reference

Complete C++ API documentation for CollectTheGems classes.

## Table of Contents

- [ACollectTheGemsGameMode](#acollectthegemsgamemode)
- [ACollectTheGemsCharacter](#acollectthegemscharacter)
- [ACollectible](#acollectible)
- [ACollectTheGemsHUD](#acollectthegemshud)

---

## ACollectTheGemsGameMode

**Header:** `Source/CollectTheGems/Public/CollectTheGemsGameMode.h`
**Source:** `Source/CollectTheGems/Private/CollectTheGemsGameMode.cpp`
**Parent Class:** `AGameModeBase`

Main game mode that manages game state, collectible tracking, and win conditions.

### Public Methods

#### Constructor

```cpp
ACollectTheGemsGameMode()
```

Initializes the game mode with default settings:
- Sets default pawn class to `ACollectTheGemsCharacter`
- Sets HUD class to `ACollectTheGemsHUD`
- Initializes counters to 0
- Sets restart delay to 3 seconds

#### BeginPlay

```cpp
virtual void BeginPlay() override
```

Called when the game starts. Counts all collectibles in the level.

**Override:** `AActor::BeginPlay()`

#### OnCollectibleCollected

```cpp
UFUNCTION(BlueprintCallable, Category = "Game")
void OnCollectibleCollected()
```

Called when a collectible is picked up. Increments the collected counter and checks win condition.

**Accessibility:** Blueprint callable
**Thread Safety:** Main thread only

#### GetCollectedCount

```cpp
UFUNCTION(BlueprintPure, Category = "Game")
int32 GetCollectedCount() const
```

Returns the number of collectibles collected so far.

**Returns:** Current collected count
**Accessibility:** Blueprint pure function

#### GetTotalCollectibles

```cpp
UFUNCTION(BlueprintPure, Category = "Game")
int32 GetTotalCollectibles() const
```

Returns the total number of collectibles in the level.

**Returns:** Total collectible count
**Accessibility:** Blueprint pure function

#### HasWon

```cpp
UFUNCTION(BlueprintPure, Category = "Game")
bool HasWon() const
```

Checks if all collectibles have been collected.

**Returns:** `true` if player has won, `false` otherwise
**Accessibility:** Blueprint pure function

### Protected Properties

#### CollectedCount

```cpp
UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "Game")
int32 CollectedCount
```

Number of collectibles collected so far.

**Default:** 0

#### TotalCollectibles

```cpp
UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "Game")
int32 TotalCollectibles
```

Total number of collectibles in the level.

**Default:** 0
**Note:** Calculated at `BeginPlay()`

#### RestartDelay

```cpp
UPROPERTY(EditDefaultsOnly, BlueprintReadWrite, Category = "Game")
float RestartDelay
```

Time in seconds before restarting level after winning.

**Default:** 3.0 seconds
**Editable:** Yes

### Private Methods

#### HandleWinCondition

```cpp
void HandleWinCondition()
```

Handles the win condition by:
1. Logging win message
2. Disabling player input
3. Scheduling level restart

**Called by:** `OnCollectibleCollected()`

#### CountTotalCollectibles

```cpp
void CountTotalCollectibles()
```

Iterates through all `ACollectible` actors in the world and counts them.

**Called by:** `BeginPlay()`

### Usage Example

```cpp
// Get game mode
ACollectTheGemsGameMode* GameMode = Cast<ACollectTheGemsGameMode>(GetWorld()->GetAuthGameMode());

// Check current progress
int32 Collected = GameMode->GetCollectedCount();
int32 Total = GameMode->GetTotalCollectibles();
UE_LOG(LogTemp, Log, TEXT("Progress: %d / %d"), Collected, Total);

// Check win condition
if (GameMode->HasWon())
{
    UE_LOG(LogTemp, Log, TEXT("Player has won!"));
}
```

---

## ACollectTheGemsCharacter

**Header:** `Source/CollectTheGems/Public/CollectTheGemsCharacter.h`
**Source:** `Source/CollectTheGems/Private/CollectTheGemsCharacter.cpp`
**Parent Class:** `ACharacter`

Player-controlled character with third-person camera, movement, and collection capabilities.

### Public Properties

#### BaseTurnRate

```cpp
UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = Camera)
float BaseTurnRate
```

Base turn rate in degrees per second for gamepad input.

**Default:** 45.0

#### BaseLookUpRate

```cpp
UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = Camera)
float BaseLookUpRate
```

Base look up/down rate in degrees per second for gamepad input.

**Default:** 45.0

### Components

#### CameraBoom

```cpp
UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = Camera, meta = (AllowPrivateAccess = "true"))
USpringArmComponent* CameraBoom
```

Camera boom positioning the camera behind the character.

**Properties:**
- Target arm length: 300 units
- Uses pawn control rotation
- Attached to root component

#### FollowCamera

```cpp
UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = Camera, meta = (AllowPrivateAccess = "true"))
UCameraComponent* FollowCamera
```

Third-person follow camera.

**Properties:**
- Attached to camera boom
- Does not use pawn control rotation
- Relative to spring arm

#### CollectionSphere

```cpp
UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = Collision, meta = (AllowPrivateAccess = "true"))
USphereComponent* CollectionSphere
```

Sphere collision for detecting nearby collectibles.

**Properties:**
- Radius: 200 units
- Query only collision
- Overlaps with WorldDynamic channel

### Public Methods

#### Constructor

```cpp
ACollectTheGemsCharacter()
```

Initializes character with:
- Capsule collision (radius: 42, height: 96)
- Character movement settings
- Camera components
- Collection sphere
- Turn rates

#### Accessors

```cpp
FORCEINLINE USpringArmComponent* GetCameraBoom() const
FORCEINLINE UCameraComponent* GetFollowCamera() const
FORCEINLINE USphereComponent* GetCollectionSphere() const
```

Component accessor functions.

**Returns:** Respective component pointers
**Inline:** Force inlined for performance

### Protected Methods

#### BeginPlay

```cpp
virtual void BeginPlay() override
```

Called when the character spawns.

**Override:** `AActor::BeginPlay()`

#### SetupPlayerInputComponent

```cpp
virtual void SetupPlayerInputComponent(UInputComponent* PlayerInputComponent) override
```

Binds input actions and axes to functions.

**Bindings:**
- Jump: Space, Gamepad A
- Interact: E, Gamepad X
- MoveForward: W/S
- MoveRight: A/D
- Turn: Mouse X
- LookUp: Mouse Y

**Override:** `APawn::SetupPlayerInputComponent()`

#### MoveForward

```cpp
void MoveForward(float Value)
```

Handles forward/backward movement input.

**Parameters:**
- `Value` - Input axis value (-1 to 1)

#### MoveRight

```cpp
void MoveRight(float Value)
```

Handles left/right movement input.

**Parameters:**
- `Value` - Input axis value (-1 to 1)

#### TurnAtRate

```cpp
void TurnAtRate(float Rate)
```

Handles gamepad turn input with rate.

**Parameters:**
- `Rate` - Normalized turn rate (0 to 1)

#### LookUpAtRate

```cpp
void LookUpAtRate(float Rate)
```

Handles gamepad look up/down input with rate.

**Parameters:**
- `Rate` - Normalized look rate (0 to 1)

#### OnInteract

```cpp
void OnInteract()
```

Called when interact key is pressed. Finds and collects the closest collectible within the collection sphere.

**Algorithm:**
1. Get all overlapping actors of type `ACollectible`
2. Find closest uncollected one
3. Call `Collect()` on it

### Character Movement Settings

```cpp
// Set in constructor
GetCharacterMovement()->bOrientRotationToMovement = true;
GetCharacterMovement()->RotationRate = FRotator(0.0f, 540.0f, 0.0f);
GetCharacterMovement()->JumpZVelocity = 600.f;
GetCharacterMovement()->AirControl = 0.2f;
```

### Usage Example

```cpp
// Spawn character
FActorSpawnParameters SpawnParams;
ACollectTheGemsCharacter* Character = GetWorld()->SpawnActor<ACollectTheGemsCharacter>(
    ACollectTheGemsCharacter::StaticClass(),
    SpawnLocation,
    SpawnRotation,
    SpawnParams
);

// Access components
USpringArmComponent* CameraBoom = Character->GetCameraBoom();
UCameraComponent* Camera = Character->GetFollowCamera();
```

---

## ACollectible

**Header:** `Source/CollectTheGems/Public/Collectible.h`
**Source:** `Source/CollectTheGems/Private/Collectible.cpp`
**Parent Class:** `AActor`

Collectible item that can be picked up by the player.

### Components

#### MeshComponent

```cpp
UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "Components")
UStaticMeshComponent* MeshComponent
```

Visual representation of the collectible.

**Default:** Engine sphere mesh (scaled to 0.5)
**Collision:** Disabled

#### CollisionSphere

```cpp
UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "Components")
USphereComponent* CollisionSphere
```

Sphere collision for overlap detection.

**Properties:**
- Radius: 50 units
- Query only collision
- Overlaps with Pawn channel
- Root component

### Public Properties

#### RotationSpeed

```cpp
UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Collectible")
float RotationSpeed
```

Rotation speed in degrees per second.

**Default:** 90.0
**Editable:** Yes

#### FloatAmplitude

```cpp
UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Collectible")
float FloatAmplitude
```

Vertical floating amplitude in units.

**Default:** 20.0
**Editable:** Yes

#### FloatSpeed

```cpp
UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Collectible")
float FloatSpeed
```

Floating animation speed multiplier.

**Default:** 2.0
**Editable:** Yes

#### PointValue

```cpp
UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Collectible")
int32 PointValue
```

Point value of this collectible.

**Default:** 1
**Editable:** Yes
**Note:** Currently not used in scoring

#### bIsCollected

```cpp
UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "Collectible")
bool bIsCollected
```

Whether this collectible has been collected.

**Default:** false
**Read-only:** Yes

#### CollectionSound

```cpp
UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Collectible")
USoundBase* CollectionSound
```

Sound to play when collected.

**Default:** nullptr
**Editable:** Yes

#### CollectionEffect

```cpp
UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Collectible")
UParticleSystem* CollectionEffect
```

Particle effect to spawn when collected.

**Default:** nullptr
**Editable:** Yes

### Public Methods

#### Constructor

```cpp
ACollectible()
```

Initializes the collectible with:
- Default property values
- Mesh and collision components
- Overlap event binding
- Tick enabled

#### BeginPlay

```cpp
virtual void BeginPlay() override
```

Called when spawned. Stores initial Z location for floating animation.

**Override:** `AActor::BeginPlay()`

#### Tick

```cpp
virtual void Tick(float DeltaTime) override
```

Called every frame. Handles rotation and floating animation.

**Parameters:**
- `DeltaTime` - Time since last frame

**Override:** `AActor::Tick()`

#### Collect

```cpp
UFUNCTION(BlueprintCallable, Category = "Collectible")
void Collect(AActor* Collector)
```

Collects this item.

**Parameters:**
- `Collector` - Actor collecting this item

**Actions:**
1. Marks as collected
2. Plays collection sound
3. Spawns collection effect
4. Notifies game mode
5. Destroys actor

**Accessibility:** Blueprint callable

#### IsCollected

```cpp
UFUNCTION(BlueprintPure, Category = "Collectible")
bool IsCollected() const
```

Checks if this collectible has been collected.

**Returns:** `true` if collected, `false` otherwise
**Accessibility:** Blueprint pure function

### Private Methods

#### OnOverlapBegin

```cpp
UFUNCTION()
void OnOverlapBegin(
    UPrimitiveComponent* OverlappedComponent,
    AActor* OtherActor,
    UPrimitiveComponent* OtherComp,
    int32 OtherBodyIndex,
    bool bFromSweep,
    const FHitResult& SweepResult
)
```

Called when something overlaps the collision sphere.

**Auto-collects** when player character overlaps.

**Delegate:** Bound to `CollisionSphere->OnComponentBeginOverlap`

### Animation

The collectible continuously:
1. **Rotates** around Z-axis at `RotationSpeed` degrees/sec
2. **Floats** up and down using sine wave:
   ```cpp
   NewZ = InitialZ + sin(Time * FloatSpeed) * FloatAmplitude
   ```

### Usage Example

```cpp
// Spawn a collectible
FActorSpawnParameters SpawnParams;
ACollectible* Collectible = GetWorld()->SpawnActor<ACollectible>(
    ACollectible::StaticClass(),
    FVector(0, 0, 100),
    FRotator::ZeroRotator,
    SpawnParams
);

// Customize properties
Collectible->RotationSpeed = 180.0f;
Collectible->FloatAmplitude = 30.0f;
Collectible->PointValue = 10;

// Manually collect
Collectible->Collect(PlayerCharacter);
```

---

## ACollectTheGemsHUD

**Header:** `Source/CollectTheGems/Public/CollectTheGemsHUD.h`
**Source:** `Source/CollectTheGems/Private/CollectTheGemsHUD.cpp`
**Parent Class:** `AHUD`

HUD class that displays game information on screen.

### Private Properties

#### CrosshairTex

```cpp
UPROPERTY()
UTexture2D* CrosshairTex
```

Crosshair texture.

**Default:** `/Engine/EngineMaterials/DefaultWhiteGrid`

#### HUDFont

```cpp
UPROPERTY()
UFont* HUDFont
```

Font for HUD text.

**Default:** `/Engine/EngineFonts/Roboto`

### Public Methods

#### Constructor

```cpp
ACollectTheGemsHUD()
```

Initializes HUD with default font and crosshair texture.

#### BeginPlay

```cpp
virtual void BeginPlay() override
```

Called when HUD starts.

**Override:** `AActor::BeginPlay()`

#### DrawHUD

```cpp
virtual void DrawHUD() override
```

Main draw call for the HUD. Called every frame.

**Draws:**
1. Crosshair in center of screen
2. Collectible counter in top-left
3. Win message (if won)
4. Restart notification (if won)

**Override:** `AHUD::DrawHUD()`

### HUD Elements

#### Crosshair

- **Position:** Center of screen
- **Size:** 16x16 pixels
- **Color:** White
- **Blend Mode:** Translucent

#### Collectible Counter

- **Position:** Top-left (20, 20)
- **Text:** "Gems: X / Y"
- **Color:** Yellow
- **Scale:** 1.5x
- **Background:** Semi-transparent black box (300x50)

#### Win Message

Displayed when all collectibles are collected:

- **Position:** Center-top (30% from top)
- **Text:** "YOU WIN!"
- **Color:** Green
- **Scale:** 3.0x
- **Outline:** Black
- **Background:** Semi-transparent black box

#### Restart Message

- **Position:** Below win message (100px offset)
- **Text:** "Restarting level..."
- **Color:** White
- **Scale:** 1.5x

### Drawing Functions

The HUD uses Canvas drawing functions:

```cpp
// Draw texture
FCanvasTileItem TileItem(Position, Texture->Resource, Size, Color);
Canvas->DrawItem(TileItem);

// Draw box
FCanvasBoxItem BoxItem(Position, Size);
BoxItem.SetColor(Color);
Canvas->DrawItem(BoxItem);

// Draw text
FCanvasTextItem TextItem(Position, Text, Font, Color);
TextItem.Scale = FVector2D(Scale, Scale);
Canvas->DrawItem(TextItem);
```

### Usage Example

```cpp
// HUD is automatically created by game mode
// Access from player controller
APlayerController* PC = GetWorld()->GetFirstPlayerController();
ACollectTheGemsHUD* HUD = Cast<ACollectTheGemsHUD>(PC->GetHUD());

// HUD draws automatically every frame
```

### Customization

To customize the HUD, modify `DrawHUD()`:

```cpp
void ACollectTheGemsHUD::DrawHUD()
{
    Super::DrawHUD();

    // Add custom drawing code here
    // Example: Draw custom widget
    FCanvasTextItem CustomText(
        FVector2D(100, 100),
        FText::FromString(TEXT("Custom Text")),
        HUDFont,
        FLinearColor::Red
    );
    Canvas->DrawItem(CustomText);
}
```

---

## Module Classes

### FCollectTheGemsModule

**Header:** `Source/CollectTheGems/CollectTheGems.h`
**Source:** `Source/CollectTheGems/CollectTheGems.cpp`
**Interface:** `IModuleInterface`

Main game module class.

#### StartupModule

```cpp
virtual void StartupModule() override
```

Called when module is loaded into memory.

#### ShutdownModule

```cpp
virtual void ShutdownModule() override
```

Called during shutdown to clean up the module.

---

## Build Configuration

### CollectTheGems.Build.cs

Build configuration for the game module.

```cpp
public class CollectTheGems : ModuleRules
{
    public CollectTheGems(ReadOnlyTargetRules Target) : base(Target)
    {
        PCHUsage = PCHUsageMode.UseExplicitOrSharedPCHs;

        PublicDependencyModuleNames.AddRange(new string[] {
            "Core",
            "CoreUObject",
            "Engine",
            "InputCore",
            "UMG",
            "Slate",
            "SlateCore"
        });
    }
}
```

**Dependencies:**
- **Core** - Core engine functionality
- **CoreUObject** - UObject system
- **Engine** - Game engine
- **InputCore** - Input handling
- **UMG** - UI widgets
- **Slate/SlateCore** - UI framework

---

## Common Patterns

### Getting Game Mode

```cpp
ACollectTheGemsGameMode* GameMode = Cast<ACollectTheGemsGameMode>(
    UGameplayStatics::GetGameMode(this)
);
```

### Getting Player Character

```cpp
ACollectTheGemsCharacter* Character = Cast<ACollectTheGemsCharacter>(
    UGameplayStatics::GetPlayerCharacter(this, 0)
);
```

### Spawning Collectibles

```cpp
for (int32 i = 0; i < 10; i++)
{
    FVector Location(FMath::RandRange(-1000, 1000), FMath::RandRange(-1000, 1000), 100);
    GetWorld()->SpawnActor<ACollectible>(ACollectible::StaticClass(), Location, FRotator::ZeroRotator);
}
```

### Logging

```cpp
UE_LOG(LogTemp, Log, TEXT("Normal message"));
UE_LOG(LogTemp, Warning, TEXT("Warning message"));
UE_LOG(LogTemp, Error, TEXT("Error message"));
```

---

## Thread Safety

All classes in this project are designed for the **main game thread** only. Do not call these methods from background threads.

For thread-safe operations, use:
- `AsyncTask()` for async work
- `FRunnable` for background threads
- Ensure callbacks execute on game thread

---

## Memory Management

All UObject-derived classes use Unreal's garbage collection:

- Use `UPROPERTY()` for member variables
- Use `TObjectPtr<>` for object references (UE5)
- Avoid raw pointers to UObjects
- Use `NewObject<>()` or `CreateDefaultSubobject<>()` for construction

---

## Performance Considerations

### Tick Functions

- `ACollectible::Tick()` runs every frame for rotation/floating
- Consider disabling tick if not animating
- Use timers for infrequent updates

### Collision

- Collection sphere uses query-only collision (no physics simulation)
- Overlap events are more efficient than traces
- Collision responses are minimal for performance

### Drawing

- HUD draws on every frame
- Canvas drawing is immediate mode (no batching)
- Keep draw calls minimal for performance

---

## Extending the API

### Creating Custom Collectibles

```cpp
UCLASS()
class ASpecialCollectible : public ACollectible
{
    GENERATED_BODY()

public:
    virtual void Collect(AActor* Collector) override
    {
        // Custom collection logic
        GiveSpecialPowerup(Collector);

        // Call parent
        Super::Collect(Collector);
    }
};
```

### Custom Game Mode

```cpp
UCLASS()
class AMyGameMode : public ACollectTheGemsGameMode
{
    GENERATED_BODY()

public:
    virtual void OnCollectibleCollected() override
    {
        Super::OnCollectibleCollected();

        // Custom logic
        UpdateHighScore();
    }
};
```

---

## References

- [Unreal Engine C++ API](https://docs.unrealengine.com/4.27/en-US/API/)
- [Gameplay Framework](https://docs.unrealengine.com/4.27/en-US/InteractiveExperiences/Framework/)
- [UObject](https://docs.unrealengine.com/4.27/en-US/ProgrammingAndScripting/ProgrammingWithCPP/UnrealArchitecture/Objects/)
