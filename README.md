
----------------------------------------------------------------

# Separate but compatible datapacks for Minecraft 26.4.1

Multiplayer-friendly and designed to work with other packs.
Most packs are proof of concepts and not intended for existing worlds.

**Table of Contents**
+ [Showcases](#showcases)
+ [Datapack Descriptions](#datapack-descriptions)
    + [Posers](#posers)
    + [42essentials](#42essentials)
    + [Portal](#portal)
    + [42source](#42source)
    + [XLTT](#xltt)
    + [Brave New World](#brave-new-world)
    + [DuhBuhDuh](#duhbuhduh)
    + [BaphomethSlab](#baphomethslab)
+ [Datapack Info](#datapack-info)
    + Setup
    + Important Notes
    + Troubleshooting
+ [Resource Pack Info (Optional)](#resource-pack-info)
    + Setup
    + Descriptions
+ [Changelog](#changelog)
+ [Contact](#contact)

----------------------------------------------------------------

# Showcases

Note that features may have changed since these were published

+ Portal
    + Planet Minecraft: https://www.planetminecraft.com/data-pack/portal-6207130/
    + Demo Video: https://www.youtube.com/watch?v=7DOdCyrxeMw

+ Posers
    + Planet Minecraft: https://www.planetminecraft.com/data-pack/posers-mannequin-building-tools/
    + Demo Video: https://www.youtube.com/watch?v=WPzqw4v9_Vg

----------------------------------------------------------------

# Datapack Descriptions

### **Modules**

Smaller packs that can safely be added and removed from worlds.

+ `42endergrief`
    + Prevent endermen from picking up blocks
+ `42pvphead`
    + Players drop their head when killed by a player

### **Posers**

Tools to make building with mannequins effortless. Currently intended for creative mode building only.

+ `/trigger 42menu`
    + Opens window to give items
+ `/trigger poser`
    + Opens window to edit mannequins
        + Works on both Poser mannequins and default unlinked mannequins
    + Contains standard entity data, mannequin specific data, and useful tools
    + Option to init mannequin as a Poser
        + This allows easier editing like breaking and replacing aligned to the grid
    + Option to unlink Poser mannequin
        + This removes datapack-specific behavior so mannequin acts as it would in vanilla, while keeping all its customizations
+ *Mannequin Poser Item*
    + Accessible from `42menu`
    + Spawns a random skin mannequin using armor stand placing mechanics
        + Mannequin is centered on a block
        + Rotation is locked to nearest multiple of 45deg
        + Mannequin is configured as a Poser (see below)
+ *Poser*
    + Placed from Mannequin Poser item
    + Cannot be pushed or attacked, but does have gravity
    + Use the "Attack key" to instantly break, dropping a new Mannequin Poser item containing its data
        + This keeps the profile, pose, attributes, items, etc from the Mannequin
    + Use the "Use key" to open the editor
        + While in editor mode, interact to place and remove armor items and hand items
    + Profile swapping
        + Use the "Use key" while holding any player head to set the Mannequin's profile
    + Can be renamed using a nametag
        + Use a blank nametag to remove the Mannequin's CustomName

### **42essentials**

Recreates some server plugin stuff using commands only.

+ `/trigger hat`
    + Puts the held item on your head
+ `/trigger kittycannon`
    + Ka-BOOM!

### **Portal**

This is a minigame pack that recreates many features from the Portal games. Not intended for normal worlds.

Optional resource pack - see [below](#resource-pack-info)

+ *Portal Guns*
    + Every player can have their own set of unlimited pairs of portals at the same time
        + Standard issue blue/orange Portal Guns are the default option
        + Every Portal Gun has a built-in link number and color, and the portals they create are always separate for each player
    + Portals physics carry over momentum
        + Any player or physics object can move through any portal
    + Portals must be placed on a 3x3 surface of a few select blocks
        + Portals can be placed on a mix of quartz, smooth stone, white wool, and a few other light blocks
    + There are 16 different colored Portal Guns for 16 different colored Portals
        + Colors run on a separate system than linking, meaning any set of colors can be paired together
        + Each color gun has a custom texture (this is the only use of resource packs in the entire datapack)
+ *Weighted Cubes*
    + Storage and Companion cubes essential for button-based testing
    + Discouragement Redirection cube to move lasers
    + Click to grab, click again to drop
    + Can be stacked and climbed
+ *Sentry Turret*
    + Shoots players in survival (and villagers)
    + Deactivates when grabbed and dropped on its back, or when hit by a cube
    + Use `Change Skin Tool` to cycle between 10+ custom skins
    + Set turret mode with the `Select Tool`
+ *Aerial Faith Plate*
    + Send anything flying through the air
    + Change launch velocity with the `Select Tool`
+ *Buttons*
    + Heavy Duty Super Buttons detect players and cubes
    + Using the `Cycle Type` tool on a Super Button will change it to only detect cubes
    + Pedestal buttons can be clicked but turn off after a short time
        + The time duration can be configured separately for each button with the `Select Tool`
        + Buttons with -1 duration will stay powered forever after being pressed once
+ *Door*
    + Doors can be powered from any type of button or a Pellet Catcher
    + Link to buttons using the `Link Equipment` tool
    + Manually open with the `Select Tool`
+ *Vital Apparatus Vent*
    + Manually trigger or power with the `Select Tool`
    + Using the `Cycle Type` tool can change the type of cube or gel dropped
    + Link to buttons using the `Link Equipment` tool
    + Drops a single cube when powered from a Pedestal Button
    + Drops a new cube when the old one is destroyed, but only if powered from a Super Button or Pellet Catcher
    + On gel mode, vents continuously drop gel while powered
+ *Gel*
    + Gels can spawn from Vital Apparatus Vents when powered
        + A powered vent will continuously drop gel
        + Gel will fall until it hits a block
        + Gel can teleport through portals
        + Gel can pass through iron bars, copper grates, and similar non-solid blocks
        + When a gel hits a block, it remains stuck to the surface
        + Some gels can stick to objects like cubes
        + Gels are linked to the vent which spawned it, so deleting the vent will delete the gel
    + There are 4 types of gels:
        + Repulsion Gel: makes surfaces and objects bouncy
        + Propulsion Gel: gives speed when running along surface
        + Conversion Gel: changes certain blocks into valid portal surfaces
            + WIP
        + Cleansing Gel: removes other gels from surfaces and objects
+ *Material Emancipation Grill*
    + Clears the portals of any player who passes through it
    + Fizzles cubes, turrets, and other physics objects that pass through it
    + Currently the size is limited to 3x3 (same as doors)
+ *Elevator*
    + Use `Select Tool` to setup elevator movement
    + Elevators can move up or down between a start point and end point
        + Elevators only start moving when a player enters the start point
        + Standing in the end point will not move the elevator back
    + Pair two elevators at different locations to create a seamless teleport effect
        + Select the entrance elevator, go to the exit elevator, and click on the Pair option
        + The entrance elevator will now teleport players to the exit elevator after it's done moving
        + The exit elevator should either be cycled to Exit Only mode or have a movement end point set up
        + When done correctly, a single elevator ride will seamlessly move the player to a new location anywhere in the world
    + Elevators can be configured to unload the previous level and/or load the next level
        + Also see section on Load Zones below for an alternative way to switch levels
+ *High Energy Pellet*
    + Pellets spawn from High Energy Pellet Launchers
    + Bounce off walls and cubes, can go through portals
    + Have a limited time before exploding (time resets through portals)
    + Used to activate High Energy Pellet Catchers
    + Cycling a High Energy Pellet Launcher will spawn Super Pellets that do not explode over time
    + Cycling a High Energy Pellet Catcher will disable the laser effect
    + Pellets will kill Sentry Turrets and players upon impact
+ *Thermal Discouragement Beam*
    + Creates a deadly laser
        + Knocks back players
        + Ignites Turrets
    + Can be redirected with Discouragement Redirection Cubes and portals
    + Used to activate Thermal Discouragement Receptacle
+ *Radio*
    + Plays the best song on repeat all day every day
+ *Spawners*
    + Spawners can be used to create portals, turrets, and other various equipment during a level
    + Spawners can be activated using the link system (buttons, etc.) or the Trigger Zone system (see below)
    + To create: use the `Select Tool` to convert available equipment into a spawner of that type
        + Portal spawners will create a portal that links to the closest player's portals
            + These are the only spawners that are visible (they appear in the early chambers in both Portal games)
            + Portal spawners can be paired together to create a cycle in which one is powered at a time
                + The delay before powering the next spawner is configurable
                + This is used in the Portal 1 level 01
        + Other spawners are invisible, but can be seen in the Select Menu
            + Use `42menu` to unhide all zones and invisible spawners within a short range of the player
        + Turret spawners will keep all attributes of the turret when it was first converted
            + This can be used to spawn turrets with a specific skin, a deactivated turret, and more
            + Changing attributes of a turret spawned by the spawner will not update the spawner
                + To update the spawner, select the new turret and click convert again
        + Super Pellets can be converted to spawners to create the special pellet that appears in the last level of the first portal game
            + After converting the pellet to a spawner, the pellet launcher can be fizzled
        + Radios can be converted to spawners so they reset to the correct position after resetting the level
        + All types of cubes can be converted to spawners, but Vital Apparatus Vents have the same functionality with Trigger Zones
    + Powering a spawner using a button or other power source will summon the correct object (and fizzle the old one)
        + Unpowering a Portal Spawner will remove the portal
        + Unpowering other types of spawners will not fizzle the object
    + Powering or unpowering through a Trigger Zone can be used to summon or fizzle any type of object (not just portals)
        + This will work for all spawners in the link
    + Trigger zones can also select a single spawner to spawn or fizzle its object
    + Combining spawners with zones can be used to create fully resettable levels
+ *Decal*
    + Decoration feature which can be placed on any block face
        + Use the `Change Skin Tool` to cycle decals
    + Has no functional uses, but can be used to assist the player, such as placing a Red X decal on the ceiling above turrets
    + Decals get covered by portals which are placed on top of it
+ *Power Wire*
    + Similar to decals but can be powered to change appearance
    + Optional feature that can connect buttons to doors (and other powerable equipment)
        + All linking is done with the `Link Tool` and is not affected in any way by power wire
        + The wire just makes it clear when something is being powered
    + Setup using the `Link Tool`
    + Use the `Change Skin Tool` to display an X or check mark, depending on its power
        + Typically, the last wire in the line has this skin, while the rest are default
    + Like all linkable objects, wire does not have to be physically connected to anything
        + For the best effect, place wire on every block between a power source and the thing it powers
+ *Fizzle Tool*
    + Destroy all equipment within a small range
+ *Cycle Tool*
    + Click near equipment to cycle between modes
    + Works with Super Buttons, Vital Apparatus Vents, Pellet Launchers, and Pellet Catchers
+ *Link Tool*
    + Used to connect Buttons and other power sources to Doors, Vital Apparatus Vents, etc.
    + To use: place any amount of equipment that should be linked together, then place the link tool anywhere
        + The link tool has unlimited range (as long as the area is loaded) and won't link any equipment that has already been linked
        + When using the link tool a second time, it will now link the new unlinked equipment
        + Any number of equipment can be linked together in one group, and once linked, they will stay linked until fizzled
    + Power Wire can be used to make the connections visible to players
        + This is optional and will not change any functionality
+ *Level Tool*
    + Sets the load level for all new equipment
    + Equipment with a load level will only work if the level is currently loaded by a player
    + Unloaded equipment will be removed from the world completely
        + The equipment will come back upon the level being loaded
    + By default, all equipment is set to always be loaded, until it's assigned a level using this tool
    + To use: place any amount of equipment that should be in the same load level, then place the level tool anywhere
        + The level tool has unlimited range (as long as the area is loaded) and won't set the level for any equipment that has already been assigned a level
        + This tool behaves similarly to the link tool (see above)
    + Levels are only considered loaded if a player has that level score, so levels can be placed close together without effecting each other or causing excessive lag
    + Automate levels using Zones (see below)
+ *Change Skin Tool*
    + Changes textures without changing functionality
    + Turrets have 10+ skins
    + Storage Cubes have an old Aperture skin
    + Various other equipment types have skin options too
+ *Select Tool*
    + Select a piece of equipment to modify it and access additional settings
        + This tool can access the features of most other tools, and more
    + Each player can only have one piece of equipment selected at once
    + Can be used to unlink equipment without having to fizzle everything and start over
+ `/trigger 42menu`
    + Opens window to give equipment and tools
    + Debug options supply commands to delete large numbers of equipment
+ *Zones*
    + Automate a wide variety of features when a player enters the zone's hitbox
    + Zones have two modes: Trigger and Load
        + Trigger zones will trigger the first time a player enters its hitbox
            + All trigger zones must be set to a load level, as the only way to reset the zone is to reload the level with a Load Zone
            + Trigger Zones can be used to power or unpower equipment, spawn portals, fizzle cubes and pellets, and more
        + Load Zones act as level transitions as an alternative for elevators
            + They can have a level to load, level to unload, or both
    + Zones can have different sized hitboxes to fit most scenarios
    + After configuring the zone with the `Select Tool`, press Hide so it can't be seen by players
    + Levels should always start with a Load Zone to load the level
        + The level will unload automatically when switching levels
            + Load Zones can be used to unload levels manually
        + Make sure the hitbox is big enough so the player cannot avoid it
+ Co-op
    + Nothing will break with multiple players online, and most individual systems fully support co-op
        + Each player can have any amount of portals without conflicts, and physics objects properly respond to multiple players
        + The level designer tools do not currently support a full co-op experience
            + Zones, level loading, elevators, etc. do not support co-op yet
    + Full co-op level support is planned for the future
+ **Important Information Specific to Portal Datapack**
    + See generic information at the end of this file
    + To ensure portal guns aren't lost when players die, run `/gamerule keep_inventory true`
    + Each update to the datapack may change how equipment spawns, functions, and gets killed
        + Before updating the datapack, it is recommended to fizzle all equipment and place it again after updating
    + Worlds running this datapack should be set to Easy, Normal, or Hard Mode (not Peaceful)
        + Running this in Peaceful Mode could cause problems with vital entities unable to be summoned
        + Turning off spawning with `/gamerule spawn_mobs false` is ok
        + `/gamerule mob_griefing false` is recommended (but not required)
            + This prevents endermen from moving blocks and breaking equipment
    + Simulation distance should be high enough to prevent nearby equipment from being unloaded
        + Most types of equipment need to be loaded in order for other things like doors and buttons to register them
        + The simulation distance should always be high enough to fit the entire current level from anywhere within the level
        + Playing with a moderate distance like 8-15 chunks is probably good enough for most cases
    + When portals are placed on walls that are only 1 block thick, light will be able to shine through
        + Setting `/gamerule advance_time false` and `/time set minecraft:midnight` will stop sunlight from coming into levels this way
        + Otherwise, making walls thicker or surrounding levels in solid boxes will solve this too
+ **Portal Games**
    + This datapack is based on the games Portal and Portal 2 by Valve
    + All rights to the Portal series belong to Valve
    + Purchase on Steam: https://store.steampowered.com/bundle/234/Portal_Bundle/

### **42source**

Proof of concept pack with common FPS content.

+ Guns
    + Fully customizable stats
    + Various preset types:
        + *Pistol*
        + *Assault Rifle*
        + *Ray Gun*
        + *RPG*
        + All presets use the custom system without hardcoding
    + Shoot and reload mechanics
    + Semi-auto and full-auto modes with customizable fire rates
+ `/trigger 42menu`
    + Opens window to give items
    + *[Custom Gun]*
        + Opens command interface to create a custom gun
            + `/function 42:src/gun/craft/custom {args:{}}`
        + Any args that are not set will fallback to default values
        + Available args:
            + `name` - string of item name
            + `model` - string of item_model
            + `gun` - compound
                + `ammo` - compound
                    + `max` - int of max ammo capacity
                + `cooldown` - compound
                    + `on_shoot` - int of minimum ticks between shots
                    + `on_swap` - int of ticks before gun can be used after selecting it in the hotbar
                + `reload_time` - int of time to reload in ticks
                + `flags` - compound containing optional unit flags (set a flag to `{}` for true or leave unset for false)
                    + `auto` - set if gun should keep firing when holding use key
                    + `cancel_reload_slowness` - set if reloading should not reduce movement speed
                    + `large_bullet` - set if gun shoots larger bullets (used for collision and hit detection)
                    + `slow_bullet` - set if bullet should move twice as slow as normal
                    + `fast_bullet` - set if bullet should move 50% faster than normal
                + `sounds` - compound containing sound instances to override (each sound is a compound that can have `replace:{}` to stop the original sound and/or `sound:{value:""}` to run as a macro with the line `$playsound $(value)`)
                    + `hit` - plays where the bullet hits something
                    + `reload_start` - plays when starting a reload
                    + `reload_finish` - plays when successfully finishing a reload
                    + `shoot` - plays when shooting
                    + `shoot_fail` - plays when attempting to shoot with no ammo
                + `particles` - compound containing particle instances to override (each particle is a compound that can have `replace:{}` to stop the original particle and/or `particle:{value:""}` to run as a macro with the line `$particle $(value)`)
                    + `hit` - appears where the bullet hits something
                    + `tracer` - appears every few blocks along bullet path
                + `bullet` - compound
                    + `item` - compound of item to render as bullet (like `{id:"minecraft:sponge"}`)
        + Examples can be found in `datapacks/42source/data/42/function/src/gun/craft/presets/`

### **XLTT**

Proof of concept pack meant to try out new features.

Optional resource pack - see [below](#resource-pack-info)

+ *O.D.M.*
    + Grappling hook + sword + rocket propulsion
    + When held, click to set hook... Then shift to reel in
    + Swapping to another item or clicking a second time will break the old hook
    + Dual weilding O.D.M. Swords allows for better mobility
    + Obtained from 42menu
+ *Titan*
    + Giant monster, doesn't like players or villagers
    + Spawns from Titan Spawn Egg from 42menu
    + Killed by slicing the back of its neck with an O.D.M. Sword
        + One hit in the right spot will guarantee a kill (even when spam clicking)
        + Hitting anywhere else on the titan will have no effect
        + Other items will have no effect
            + Any item can be used to kill titans when in creative mode
+ *Cursed Wine*
    + Throw at a villager to infect it... Scream to turn the villager into a titan
    + Obtained from 42menu
    + Villagers stay infected forever and can't come back after being turned
+ *Scream Ability*
    + Turns infected villagers into titans (within its range)
    + Can be used from 42menu
+ `/trigger 42menu`
    + Opens window to give items and use abilities

### **Brave New World**

Datapack to test custom dimensions and biomes. Do not add to existing worlds, as it cannot be removed.

+ *New Dimension*
    + Just a superflat world for testing
    + Custom biome to make it look cooler

### **DuhBuhDuh**

For testing some dbd mechanics and new datapack features. Not intended for actual use.

+ *Movement system*
    + No jumping
    + Different movement speeds for survivors and killers
+ *Planned additions*
    + Recreate crouching/walking/sprinting movements
    + Limited perk selection system
    + Terror radius effects

### **BaphomethSlab**

For datapack testing purposes only. Everything is experimental and may not be updated. Not intended for use ever.

+ *Fixes game chat (green text and purple /me)*
+ *Test util functions using macros*
    + `concat`
        + Joins an NbtList of strings into a single string
        + Optionally adds a custom separator between strings

----------------------------------------------------------------

# Datapack Info

### **Setup**

+ Datapacks are placed into a specific Minecraft world and only function within that world
+ Download one or more datapacks from the `stable releases` folder or [GitHub Releases](https://github.com/Baphomet42/Data-Packs/releases)
    + The files not within the `stable releases` are the current dev branch and may be unstable
    + Only use the packs in the correct Minecraft version
+ Place any number of datapacks into `.minecraft/saves/<World Name Here>/datapacks/`
    + The final path should look something like `.minecraft/saves/New World/datapacks/Portal v0.0 mc1.20.zip`
    + If the world is running while the folder is placed, use the `/reload` command
+ To enable custom textures for applicable datapacks, follow the Resource Pack setup below

### **Important**

+ Read the full description of each pack before adding to a world
+ Only use the datapacks in the listed supported Minecraft version
+ If using multiple of these packs together, make sure they have matching version numbers in the zip name
+ Like all custom command creations, it is possible that bugs could result in some disasters happening to your world
    + Always backup your world before using the datapack and frequently while using
    + Never run the datapack in a newer or older version of Minecraft than the current datapack version
    + Downloading the newest version of a datapack will upgrade features, but may break how the current features work in your world
        + To be safe, it is recommended to remove all features of the datapack from your world before loading a new version of the datapack or a different Minecraft version
    + Consider all datapacks to be early access proof of concepts
        + Features are prone to change
        + There will probably be bugs
        + They are updated very irregularly
+ All datapacks are by BaphomethLabs
    + Credit and link to this repo if used
        + (https://github.com/Baphomet42/Data-Packs)
    + Feel free to showcase or fork as long as credit is given and a link here is supplied

### **Troubleshooting**

+ Common Problems:
    + Nothing is working
        + Make sure the datapacks are in the correct folder and you're on the correct version of Minecraft
        + Run `/datapack list`
            + If a pack is listed in the enabled section, it is loaded
            + If a pack is listed in the available section, run `/datapack enable <pack>`
                + The pack name should be autocompleted with tab
                + Run `/reload` to save changes
        + Try the `/reload` command or leave and rejoin the world
        + Open the Advancements menu ingame (default keybind `L`)
            + Look for the "42dominion" category
            + Each symbol with a yellow background represents one of the installed datapacks
    + The items look like carrots or fungus on a stick
        + See below section for "Resource Pack Info"
    + Something is broken after updating the datapack version or Minecraft version
        + Check the changelog below to see if that addresses the problem
        + Try deleting the custom items in your inventory and getting new ones with 42menu
        + If it is still broken, you will likely have to remove the datapack features manually and re-add them
            + Kill custom entities
            + Remove custom items from inventories and chests
            + Use the datapack tools to recreate everything in the new version
    + The pack does not work properly with another datapack
        + All 42datapacks work with each other and do what is possible to try to improve compatibility with other packs
        + Not much can be done about this

+ Portal Datapack:
    + Where are the portal guns and other equipment?
        + Run `/trigger 42menu` to open the 42datapacks menu, then select one of the options to get items
            + Make sure you're in creative mode when clicking on an option
    + Equipment stopped working after using the level tool
        + Only one level is loaded at a time to help with performance (or one level per player in multiplayer)
        + Use the select tool to select unloaded equipment, then press `[Load Level]`
    + There was an error message in chat that started with "42datapack error (3):"
        + "Failed to load Portal level. Level goes outside the render distance"
            + This happens when the full level area isn't inside the player's render distance (and simulation distance)
            + It can also happen when teleporting into a level, if the world hasn't had time to load all the chunks yet
            + Try increasing your render distance, then run `/function 42:portal/level/unload` to unload the level and try again

+ Something else?
    + Make sure to read this whole file to see if that answers the question
    + See contact section below for more

----------------------------------------------------------------

# Resource Pack Info

+ For datapacks: Portal, XLTT
+ Note: Fully compatible with other packs without overriding anything
+ Resource pack is optional but highly recommended
    + Important: For the best experience without using the resource pack, follow the "Configure datapacks" steps within the "Setup" section below

### **Setup**

+ Download pack from the `stable releases` folder or [GitHub Releases](https://github.com/Baphomet42/Data-Packs/releases)
    + The files not within the `stable releases` are the current dev branch and may be unstable
    + There is only one resource pack and it handles all datapacks

+ Install pack (do only one of the following)
    + a- Place `resources.zip` into the world save path like `.minecraft/saves/New World/resourcepacks/resources.zip`
        + Textures will load automatically each time you join the world
        + Textures will not work outside the world
        + All players will automatically see the textures
        + The file must remain zipped and be named exactly `resources.zip`
    + b- Place the Resource Pack into `.minecraft/resourcepacks/` and enable it in the ingame settings
        + Textures will load when enabled in Resource Pack Settings
        + Textures will stay loaded outside the specific world
            + No vanilla textures are overridden, so the pack will have no effect without the datapack also loaded
        + Only players who add the resource pack will see the textures
        + You can rename or unzip the Resource Pack for convenience

+ Configure datapacks
    + Newly installed datapacks will have the resource pack enabled by default
        + No further configuration is needed unless you want to change this setting
    + The Portal and XLTT datapacks both have config settings to disable the use of the resource pack
        + Each datapack has separate config settings
        + The setting is saved to the world so it affects all players
        + The setting will not affect items already in the world, so new items with the updated setting must be given from `42menu`
    + Follow these steps to enable or disable the use of the resource pack for a given datapack:
        + Run `/trigger 42menu`
        + Click the Config symbol in one of the datapack menus
        + Click `Enable` or `Disable` next to the "Resource pack" option
        + The setting will apply immediately without needing to `/reload`

**Portal Resources**

+ Resource pack optional
    + Most features use display entities, no resource pack needed
    + The only use of the resource pack is for the following:
+ Custom item texture for Portal Gun
    + Without resource pack it's a carrot/fungus on a stick

**XLTT Resources**

+ Resource pack optional
    + Most features use display entities, no resource pack needed
    + The only use of the resource pack is for the following:
+ Custom item texture for O.D.M. Sword
    + Without resource pack it's a stone sword

----------------------------------------------------------------

# Changelog

+ `v0.13.1+mc26.4.1` Minor Update (12/19/2026)
    + **All datapacks**
        + Supported versions: 26.4 - 26.4.1

+ `v0.13.0+mc26.4` Major Update (12/5/2026)
    + **IMPORTANT**
        + The required Minecraft version has changed to 26.4
    + **All datapacks**
        + Supported versions: 26.4
    + **Portal**
        + Huge performance enhancements
            + MSPT dropped by over 50% for the most complex levels
    + **42endergrief**
        + New module datapack to prevent endermen from picking up blocks
    + **42pvphead**
        + New module datapack to make players drop their head when killed by a player

+ `v0.12.0+mc26.3` Major Update (9/12/2026)
    + **IMPORTANT**
        + The required Minecraft version has changed to 26.3
    + **All datapacks**
        + Supported versions: 26.3
    + **Portal**
        + Portal Gun changes
            + Portal Gun items can now contain both colors instead of using separate items for each color
                + Portal Guns can be configured with 1 color (Single Portal Device), 2 colors (Dual Portal Device), or 0 colors (Disabled Portal Device)
            + The "attack" key is now used to fire the secondary portal, while the "use" key still fires the main color
            + The texture coloring now changes depending on the most recent fired color
            + The item name now shows both colors (if applicable)

+ `v0.11.0+mc26.2` Major Update (6/16/2026)
    + **IMPORTANT**
        + The required Minecraft version has changed to 26.2
        + Before updating existing worlds with the datapacks:
            + Full reinstall is recommended
                + Use the datapack features to remove all items/entities/etc
                + Remove all objectives and teams
                + Delete all storage data
            + Remove all 42datapacks and replace them with the current versions
    + **All datapacks**
        + Supported versions: 26.2
    + **Portal**
        + Level system changes
            + The level format has been reworked
                + All existing levels will need to be recreated in the new format
                + Old format example: `storage 42:portal_levels` = `{115:{btn:[ ... ],door:[ ... ], ... }}`
                + New format example: `storage 42:portal/levels` = `{levels:[{lvl:115,equipment:{btn:[ ... ],door:[ ... ], ... },format:1}]}`
            + Levels have a `format` version which can be used to track incompatible save data
                + Eventually this format could be used to datafix levels automatically
                + While the pack is still in early access, there will be no datafixing, and the format may not be updated for every minor change
        + Added gels
            + Gels can drop from Vital Apparatus Vents
            + Repulsion Gel (blue) makes surfaces and objects bouncy
            + Propulsion Gel (orange) reduces surface friction
            + Conversion Gel (white) is currently WIP
            + Cleansing Gel (clear) can remove gels from surfaces and objects
        + Added decals
            + Decals can be placed on any block surface and are for decoration only
            + Example use cases are to place on the ceiling above Sentry Turrets or to indicate where an Aerial Faith Plate will launch entities
        + Revamped motion physics
            + Air drag is nullified after using Aerial Faith Plates and when passing through portals
            + Motion is preserved in more cases after passing through portals
        + Elevator changes
            + Elevator teleports are now more seamless
            + Levels can now be loaded or unloaded by using an elevator
                + Load zones still exist as an alternative (see below)
            + Elevators now partially unload with the level
                + An elevator will stay loaded if the previous or current level is loaded
                + When an elevator partially unloads, it leaves a single entity behind which can still detect players like a load zone
        + Zone changes
            + Load zone reworked to optionally set a level to unload and a level to load
                + Load zones and elevators use the same internal logic to transition levels
            + Trigger zones now act like other level equipment and can be unloaded
            + Removed death zones
                + Defining out-of-bounds regions will eventually become part of the level system
        + Portal spawners can be joined in a group to power 1 at a time in a cycle
        + Misc fixes and performance improvements
    + **XLTT**
        + Improved O.D.M. physics
            + Air drag is reduced during O.D.M flight

+ `v0.10.0+mc26.1` Major Update (3/19/2026)
    + **IMPORTANT**
        + The required Minecraft version has changed to 26.1
    + **All datapacks**
        + Supported versions: 26.1 - 26.1.2

+ `v0.9.0+mc1.21.11` Major Update (12/6/2025)
    + **IMPORTANT**
        + The required Minecraft version has changed to 1.21.11
    + **All datapacks**
        + Minecraft version updated to 1.21.11
    + **42source**
        + Firing a gun no longer slows movement
    + **Historically Accurate Crafting**
        + Datapack is no longer supported
        + Spear recipe conflicted with shovel and broke reality
    + **XLTT**
        + Revamped O.D.M. physics

+ `v0.8.1+mc1.21.10` Minor Update (10/7/2025)
    + **All datapacks**
        + Supported versions: 1.21.9 - 1.21.10

+ `v0.8.0+mc1.21.9` Major Update (9/27/2025)
    + **IMPORTANT**
        + The required Minecraft version has changed to 1.21.9
    + **All datapacks**
        + Minecraft version updated to 1.21.9
    + **Posers**
        + New datapack for decorating with mannequins in creative mode

+ `v0.7.2+mc1.21.8` Minor Update (7/17/2025)
    + **All datapacks**
        + Supported versions: 1.21.7 - 1.21.8

+ `v0.7.1+mc1.21.7` Minor Update (6/30/2025)
    + **IMPORTANT**
        + The required Minecraft version has changed to 1.21.7
    + **All datapacks**
        + Minecraft version updated to 1.21.7

+ `v0.7.0+mc1.21.6` Major Update (6/12/2025)
    + **IMPORTANT**
        + The required Minecraft version has changed to 1.21.6
    + **All datapacks**
        + Minecraft version updated to 1.21.6
    + **Portal**
        + Added Thermal Discouragement Beams
            + Emitters can be powered to shoot a laser
            + Receptacles can be powered by the laser
            + Lasers can be redirected using Discouragement Redirection Cubes

+ `v0.6.0+mc1.21.5` Major Update (3/23/2025)
    + **IMPORTANT**
        + The required Minecraft version has changed to 1.21.5
    + **All datapacks**
        + Minecraft version updated to 1.21.5
    + **42source**
        + New pack to recreate common FPS content
        + Added guns
            + Highly customizable stats
            + Basic presets
                + Pistol
                + Assault Rifle
                + Ray Gun

+ `v0.5.0+mc1.21.4` Major Update (12/3/2024)
    + **IMPORTANT**
        + The required Minecraft version has changed to 1.21.4
        + Before updating existing worlds with the datapacks:
            + Full reinstall is recommended
                + Use the datapack features to remove all items/entities/etc
                + Remove all objectives and teams
                + Delete all storage data
            + Remove all 42datapacks and replace them with the current versions
        + Large backend rewrites to improve performance and consistency will break all items/entities/etc from previous datapack versions
    + **All datapacks**
        + Minecraft version updated to 1.21.4
        + Large performance boosts
            + General MSPT improvements and better scalability
        + Consistency rewrites
            + Nearly every file was edited for better consistency on naming conventions
        + Fixed a ton of bugs
    + **Portal**
        + Resource pack update
            + Adjusted look to Portal Gun items
            + Now fully compatible with external packs
            + Playing without the pack will cause the Portal Gun items to have a missing texture
                + Everything else in-world will continue to work without the resource pack
            + The datapack can be configured to run without custom assets in config settings
        + Considerably more turrets and other physics objects can exist at the same time before slowing the tick rate
        + Updated visuals for various equipment
    + **XLTT**
        + Resource pack update
            + New texture for O.D.M. Sword
            + Now fully compatible with external packs
            + Playing without the pack will cause the O.D.M. Sword items to have a missing texture
                + Everything else in-world will continue to work without the resource pack
            + The datapack can be configured to run without custom assets in config settings

+ `v0.4.1+mc1.21.3` Minor Update (10/23/2024)
    + **All datapacks**
        + Supported versions: 1.21.2 - 1.21.3

+ `v0.4.0+mc1.21.2` Major Update (10/20/2024)
    + **IMPORTANT**
        + The required Minecraft version has changed to 1.21.2
    + **All datapacks**
        + Minecraft version updated to 1.21.2

+ `v0.3.1+mc1.21.1` Minor Update (8/8/2024)
    + **All datapacks**
        + Supported versions: 1.21 - 1.21.1
    + **XLTT**
        + Titans now only attack players and villagers
    + **Essentials**
        + `/trigger kittycannon`
            + Now spawns a random cat variant
            + No longer pushes entities
    + **Historically Accurate Crafting**
        + Uncovered the true netherite armor recipes

+ `v0.3.0+mc1.21` Major Update (8/2/2024)
    + **IMPORTANT**
        + The required Minecraft version has changed to 1.21
        + Before updating existing worlds with the datapacks:
            + Full reinstall is recommended
                + Use the datapack features to remove all items/entities/etc
                + Remove all objectives and teams
                + Delete all storage data
            + Remove all 42datapacks and replace them with the current versions
    + **All datapacks**
        + Minecraft version updated to 1.21
        + Many objectives, teams, tags, and storages have new names to be more consistent
        + General improvements, bug fixes, and optimizations
    + **XLTT**
        + `O.D.M. Sword` item has changed
            + Get new version from 42menu
            + Now acts more like Netherite Sword (but less durability)
        + `Titan` mob has been completely reworked
            + Uses more vanilla AI
            + New look
        + `Cursed Wine` no longer appears glitchy to client
    + **Essentials**
        + `/trigger hat` can now swap mainhand and helmet items

+ `v0.2.1+mc1.20.6` Minor Update (4/29/2024)
    + **All datapacks**
        + Supported versions: 1.20.5 - 1.20.6

+ `v0.2.0+mc1.20.5` Major Update (4/20/2024)
    + **IMPORTANT**
        + The required Minecraft version has changed to 1.20.5
        + Before updating existing worlds with the datapacks:
            + Remove all 42datapacks and replace them with the current versions
        + After updating world:
            + Any items from the datapacks will no longer work properly
                + Get the updated items from 42menu
    + **All datapacks**
        + Minecraft version updated to 1.20.5
    + **Portal**
        + Fixed issue where saved level data could be deleted if the level tries to load outside the render distance
    + **XLTT**
        + O.D.M. movement changed
            + Boosting while free falling will now take initial gravity into account

----------------------------------------------------------------

# Contact

+ For questions, feedback, etc:
    + Make sure to first read through this entire file to see if it answers the question
    + You can ask questions or leave feedback on the Planet Minecraft links in the showcases section above
    + You can also message me on discord: `baphomet42`

----------------------------------------------------------------

*© 2027 BaphomethLabs*

----------------------------------------------------------------
