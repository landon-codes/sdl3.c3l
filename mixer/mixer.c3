module sdl3::mixer;

typedef Mixer = void*;
typedef AudioDeviceId = CUInt;

const AudioDeviceId AUDIO_DEVICE_DEFAULT_PLAY = (AudioDeviceId)0xFFFFFFFFu;

struct AudioSpec
{
	AudioFormat format;
	CInt channels;
	int freq;
}

extern fn Mixer create_mixer(AudioSpec spec) @cname("MIX_CreateMixer");
extern fn Mixer create_mixer_device(AudioDeviceId deviceId, AudioSpec* spec) @cname("MIX_CreateMixerDevice");
extern fn void destroy_mixer(Mixer mixer) @cname("MIX_DestroyMixer");
