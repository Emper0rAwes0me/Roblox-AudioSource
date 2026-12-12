# Roblox-AudioSource
Use the new Roblox Audio API to create audio sources to play sounds from, as well as the ability to modify the output stream. <br />
Grab it from the Roblox Creator Store, or download the .lua file and copy it to your game.<br />
https://github.com/Emper0rAwes0me/Roblox-AudioSource/tree/main

# Setup an Audio Source
```lua
local audioSource = require(path.to.module)

local AUDIO_ID = 16190757458
local audio = audioSource.new(workspace.CurrentCamera)
audio:PlaySong(AUDIO_ID)
```

# Methods/Functions

## audioSource.new(listenOrigin: PVInstance)
Creates a new Audio Source. <br />
Takes one optional argument: <br />
- `listenOrigin: PVInstance` - Any object with a CFrame property where the audio will play from. Defaults to `workspace.CurrentCamera`. <br />

## audioSource:AddListener(name: string, listenOrigin: PVInstance) <br />
Add a new listener to the Audio Source, with a given name. <br />
Takes two required positional arguments: <br />
- `name: string` - The name of the listener.  <br />
- `listenOrigin: PVInstance` - Any object with a CFrame property where the audio will play from.  <br />

## audioSource:RemoveListener(name: string) 
Remove a listener. <br />
Takes one positional argument:  <br />
- `name: string` - The name of the listener.  <br />

## audioSource:PlaySound(soundId: number)
Plays a Sound to each Listener. This method is unsafe - it will not check if the soundId is valid, or if the game has access to it. <br />
Takes one required argument: <br />
- `soundId: number` - The AssetId of the sound to play. <br />

## audioSource:SetVolume(volume: number)
Set the Audio Fader's volume. <br />
Takes one required argument: <br />
- `volume: number` - The number to set the audio fader's volume to. Ranges from 0-10. <br />

## audioSource:SetLowGain(value: number)
Set the Audio Equalizer's `LowGain` property. <br />
Takes one required argument: <br />
- `value: number` - The number to set the LowGain property to. <br />

## audioSource:SetLowGain(value: number)
Set the Audio Equalizer's LowGain property. <br />
Takes one required argument: <br />
- `value: number` - The number to set the LowGain property to. <br />

## audioSource:SetMidGain(value: number)
Set the Audio Equalizer's `MidGain` property. <br />
Takes one required argument: <br />
- `value: number` - The number to set the MidGain property to. <br />

## audioSource:SetHighGain(value: number)
Set the Audio Equalizer's HighGain property. <br />
Takes one required argument: <br />
- `value: number` - The number to set the HighGain property to. <br />

## audioSource:GetEQ()
Returns the Audio Equalizer's LowGain, MidGain and HighGain property values.

## audioSource:StopSound()
Stops the currently playing sound.

## audioSource:SetLooping(shouldLoop : boolean)
Set the Audio Player's `Looping` property. <br />
Takes one required argument: <br />
- `shouldLoop: boolean` - The value to set the Looping property to.

## audioSource:GetSpectrumData()
Returns the Audio's Spectrum Analyzer data. Returns nothing if called on the server.

## audioSource:SetMidRange(lower: number, upper: number)
Set the Audio Equalizer's `MidRange` property. Argument `lower` must be smaller then `upper`.  <br />
Takes two required positional arguments:  <br />
- `lower: number` - The lower bound of the `NumberRange` to set the MidRange property to.
- `upper: number` - The upper bound of the `NumberRange` to set the MidRange property to.



