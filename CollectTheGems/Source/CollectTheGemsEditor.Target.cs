// Copyright 2026, All Rights Reserved.

using UnrealBuildTool;
using System.Collections.Generic;

public class CollectTheGemsEditorTarget : TargetRules
{
	public CollectTheGemsEditorTarget(TargetInfo Target) : base(Target)
	{
		Type = TargetType.Editor;
		DefaultBuildSettings = BuildSettingsVersion.V2;
		ExtraModuleNames.Add("CollectTheGems");
	}
}
