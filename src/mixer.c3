module sdl3::mixer;

typedef Mixer = void*;
typedef Track = void*;
typedef Audio = void*;
typedef AudioDeviceId = CUInt;
typedef PropertiesID = CUInt;

constdef AudioFormat : inline uint
{
	AUDIO_UNKNOWN = 0x0000,
	AUDIO_U8      = 0x0008,
	AUDIO_S8      = 0x8008,
	AUDIO_S16LE   = 0x8010,
	AUDIO_S16BE   = 0x9010,
	AUDIO_S32LE   = 0x8020,
	AUDIO_S32BE   = 0x9020,
	AUDIO_F32LE   = 0x8120,
	AUDIO_F32BE   = 0x9120,

	// Native byte-order aliases
	AUDIO_S16 = env::BIG_ENDIAN ? AUDIO_S16BE : AUDIO_S16LE,
	AUDIO_S32 = env::BIG_ENDIAN ? AUDIO_S32BE : AUDIO_S32LE,
	AUDIO_F32 = env::BIG_ENDIAN ? AUDIO_F32BE : AUDIO_F32LE,
}

struct AudioSpec
{
	AudioFormat format;
	CInt channels;
	int freq;
}

const AudioDeviceId AUDIO_DEVICE_DEFAULT_PLAY = (AudioDeviceId)0xFFFFFFFFu;

extern fn bool init() @cname("MIX_Init");
extern fn void quit() @cname("MIX_Quit");

extern fn Audio load_audio(Mixer mixer, ZString path, bool predecode) @cname("MIX_LoadAudio");
extern fn void destroy_audio(Audio audio) @cname("MIX_DestroyAudio");
extern fn Track create_track(Mixer mixer) @cname("MIX_CreateTrack");
extern fn void destroy_track(Track track) @cname("MIX_DestroyTrack");

extern fn bool set_track_audio(Track track, Audio audio) @cname("MIX_SetTrackAudio");
extern fn bool play_track(Track track, PropertiesID options) @cname("MIX_PlayTrack");
extern fn bool stop_track(Track track, int fadeOutFrames) @cname("MIX_StopTrack");
extern fn bool pause_track(Track track) @cname("MIX_PauseTrack");
extern fn bool resume_track(Track track) @cname("MIX_ResumeTrack");
extern fn bool play_audio(Mixer mixer, Audio audio) @cname("MIX_PlayAudio");

extern fn bool track_playing(Track track) @cname("MIX_TrackPlaying");
extern fn bool track_paused(Track track) @cname("MIX_TrackPaused");

extern fn bool set_track_gain(Track track, float gain) @cname("MIX_SetTrackGain");

extern fn Mixer create_mixer(AudioSpec spec) @cname("MIX_CreateMixer");
extern fn Mixer create_mixer_device(AudioDeviceId deviceId, AudioSpec* spec) @cname("MIX_CreateMixerDevice");
extern fn void destroy_mixer(Mixer mixer) @cname("MIX_DestroyMixer");