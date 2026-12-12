--https://github.com/Emper0rAwes0me/Roblox-AudioSource/tree/main

local audioSource = {}
audioSource.__index = audioSource

local function wireInstances(source,target)
	local wire = Instance.new("Wire")
	wire.Name = source.Name.."To"..target.Name
	wire.SourceInstance = source
	wire.TargetInstance = target
	wire.Parent = source
	
	return wire
end

function audioSource:AddListener(name: string, parent: Object)
	if not name or not parent then return end
	local listener = Instance.new("AudioListener", parent)
	wireInstances(listener, self.output)
	self.listeners[name] = listener
	return listener
end

function audioSource:RemoveListener(name: string)
	if not name then return end
	local listener = self.listeners[name]
	if listener then
		listener:Destroy()
		self.listeners[name] = nil
	end
end

function audioSource:PlaySound(soundId: string)
	self.player:Stop()
	self.player.AssetId = "rbxassetid://"..soundId
	self.player.TimePosition = 0
	self.player:Play()
end

function audioSource:SetVolume(volume: number)
	if volume == nil then return end
	self.fader.Volume = volume
end

function audioSource:SetLowGain(value: number)
	if value == nil then return end
	self.equalizer.LowGain = value
end

function audioSource:SetMidGain(value: number)
	if value == nil then return end
	self.equalizer.MidGain = value
end

function audioSource:SetHighGain(value: number)
	if value == nil then return end
	self.equalizer.HighGain = value
end

function audioSource:GetEQ()
	return self.equalizer.LowGain, self.equalizer.MidGain, self.equalizer.HighGain
end

function audioSource:StopSound()
	self.player:Stop()
end

function audioSource:SetLooping(shouldLoop: boolean)
	if shouldLoop == nil then return end
	self.player.Looping = shouldLoop
end

function audioSource:GetSpectrumData()
	return self.analyzer:GetSpectrum()
end

function audioSource:SetMidRange(lower, upper)
	if lower > upper then warn("Lower bound cannot be higher than upper bound.") return end
	if lower == nil or upper == nil then return end
	self.equalizer.MidRange = NumberRange.new(lower,upper)
end

function audioSource.new(listenOrigin: Object)
	listenOrigin = listenOrigin or workspace.CurrentCamera
	local listenerName = listenOrigin.Name
	
	local listener = Instance.new("AudioListener", listenOrigin)
	local output = Instance.new("AudioDeviceOutput",listener)
	wireInstances(listener, output)
	
	local audioPlayer = Instance.new("AudioPlayer")
	local fader = Instance.new("AudioFader")
	local equalizer = Instance.new("AudioEqualizer")
	local analyzer = Instance.new("AudioAnalyzer")
	
	--fader.Bypass = true
	
	audioPlayer.AutoLoad = true
	audioPlayer.Looping = true
	
	equalizer.MidRange = NumberRange.new(500,5000)
	equalizer.LowGain = -7
	equalizer.MidGain = -7
	equalizer.HighGain = -7
	
	audioPlayer.Parent = output
	fader.Parent = audioPlayer
	equalizer.Parent = audioPlayer
	analyzer.Parent = audioPlayer
	
	wireInstances(audioPlayer, fader)
	wireInstances(fader, equalizer)
	wireInstances(equalizer, analyzer)
	
	local eqToOutput = wireInstances(equalizer, output)
	
	local self = setmetatable({
		listeners = {[listenerName] = listener},
		output = output,
		player = audioPlayer,
		fader = fader,
		equalizer = equalizer,
		analyzer = analyzer,
		wire = eqToOutput,
	},audioSource)
	
	return self
end

return audioSource
