# Managed campaign plugins

The original SDK code, examples and documentation use the MIT License. See LICENSE.txt in the installed SDK folder. The game assemblies and third-party components retain their own terms.

## Try the sample

1. Close the game. Copy Example.dll from this SDK directory into the adjacent Mods/Plugins directory. If you are building from source, run Build-Example.ps1 in the Windows build's Mods/SDK directory first.
2. At the title screen open Settings > Mods > DLL plugins. Check **Enable DLL plugins for this session**. The switch applies immediately. Start Campaign.
3. Check F10 > Mods > DLL plugins for the loaded count. The example adds Orchard Morty (number 179, Paper) to the species table and Orchard to the dimension pool. These are eligible for random generation. The sample reuses the original art and geometry.
4. Restart the game to return to the regular campaign and Multiplayer. To uninstall, move the DLL out of Plugins while the game is closed.

## Safety and saves

The switch starts off each launch. Every managed DLL directly in Plugins is loaded on campaign entry if you opt in. Plugins run with the game's full Windows permissions. Install only trusted code. The Lua instruction limit and restricted environment do not apply. The multiplayer lock is enforced by the game and cannot defend against deliberately malicious code running with those same permissions.

Once DLL loading starts, the game blocks Multiplayer until restart, even if a plugin fails. Entering Multiplayer before starting Campaign clears a pending DLL selection.

Your first DLL campaign starts from a copy of your regular progress. It then saves separately under %USERPROFILE%/AppData/LocalLow/Pocket Mortys Offline/Pocket Mortys/DLLCampaign. This profile is shared by all DLL combinations. Keep backups and retain any plugins that own saved IDs. Removing a plugin can break a modded save. Lua-only play still uses the normal campaign save.

## Build a plugin

Use the included C# source and PowerShell build script as a template. Compile against the matching Windows build's DesktopMortys_Data/Managed assemblies. Reference additional Unity modules as needed. Do not copy the game's reference assemblies into Plugins. The host accepts managed .NET assemblies. Native DLLs are unsupported.

Implement ICampaignPlugin on a public, non-abstract class with a public parameterless constructor. Register(CampaignRegistry api) is called once on first DLL campaign entry, before game definitions are available. DLL filenames determine registration order. The registry remains until process exit.

- api.Definitions receives (string table, SimpleJSON.JSONNode rows) on each campaign setup, before the corresponding indexes are built. Use api.Clone(rows, templateId, newId) for a unique row copied from an existing entry. Supply unique IDs and numbers. Inspect Assets/Resources/JSONs/SinglePlayer in the Unity project for schemas.
- Tables include MortyInfo, WorldInfo, AttackInfo, ItemInfo, RecipeInfo, TrainerInfo, QuestInfo, InteractionInfo, NPCInfo, SignPostInfo, PlayerAvatarInfo and tournament tables. Tables are passed in setup order. Validate changes before mutating them. A plugin exception does not roll back earlier edits.
- api.Text maps Page/ID/tag to display text for any language. The first matching plugin wins. See Example.cs.
- api.Backgrounds maps world IDs to Unity sprites. api.Segments maps full segment resource paths to UnityEngine.Object arrays of compatible prefabs. Use the same paths, components, joints and dimensions as SegmentResourcePool. Supply prefabs through your own asset bundle if needed. The included example uses existing assets.
- api.Event receives (string hook, string id, int amount, string detail) for the events in the Lua guide. Calling gameplay functions from an event can trigger further events. Guard against recursion and clean up Unity objects when leaving the campaign.
- The host logs failures to Player.log. A failing event callback is disconnected. Rebuild against each new game version and restart to update assemblies.
