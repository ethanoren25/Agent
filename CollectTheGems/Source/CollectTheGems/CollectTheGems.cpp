// Copyright 2026, All Rights Reserved.

#include "CollectTheGems.h"
#include "Modules/ModuleManager.h"

void FCollectTheGemsModule::StartupModule()
{
	// This code will execute after your module is loaded into memory; the exact timing is specified in the .uplugin file per-module
}

void FCollectTheGemsModule::ShutdownModule()
{
	// This function may be called during shutdown to clean up your module. For modules that support dynamic reloading,
	// we call this function before unloading the module.
}

IMPLEMENT_PRIMARY_GAME_MODULE(FCollectTheGemsModule, CollectTheGems, "CollectTheGems");
