module sdl3::mixer;

typedef Audio = void*;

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

extern fn Audio load_audio(Mixer mixer, ZString path, bool predecode) @cname("MIX_LoadAudio");
extern fn void destroy_audio(Audio audio) @cname("MIX_DestroyAudio");

extern fn bool play_audio(Mixer mixer, Audio audio) @cname("MIX_PlayAudio");