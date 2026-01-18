// Copyright 2026, All Rights Reserved.

using UnrealBuildTool;
using System.Collections.Generic;

public class CollectTheGemsTarget : TargetRules
{
	public CollectTheGemsTarget(TargetInfo Target) : base(Target)
	{
		Type = TargetType.Game;
		DefaultBuildSettings = BuildSettingsVersion.V2;
		ExtraModuleNames.Add("CollectTheGems");
	}
}
