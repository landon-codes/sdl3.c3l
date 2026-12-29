module sdl3::mixer;

typedef Track = void*;
typedef PropertiesID = CUInt;

extern fn Track create_track(Mixer mixer) @cname("MIX_CreateTrack");
extern fn void destroy_track(Track track) @cname("MIX_DestroyTrack");

extern fn bool set_track_audio(Track track, Audio audio) @cname("MIX_SetTrackAudio");
extern fn bool play_track(Track track, PropertiesID options) @cname("MIX_PlayTrack");
extern fn bool stop_track(Track track, int fadeOutFrames) @cname("MIX_StopTrack");
extern fn bool pause_track(Track track) @cname("MIX_PauseTrack");
extern fn bool resume_track(Track track) @cname("MIX_ResumeTrack");

extern fn bool track_playing(Track track) @cname("MIX_TrackPlaying");
extern fn bool track_paused(Track track) @cname("MIX_TrackPaused");

extern fn bool set_track_gain(Track track, float gain) @cname("MIX_SetTrackGain");
