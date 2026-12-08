///|
/// Plays a series of audio URIs, but does all the hard work on another thread so that any slowness with preparing or loading doesn't block the calling thread.
/// Docs: <https://developer.android.com/reference/android/media/AsyncPlayer>
/// java: android.media.AsyncPlayer
pub struct AsyncPlayer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AsyncPlayer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AsyncPlayer with fn from_jobject(obj) {
  AsyncPlayer(obj)
}

///|
pub impl @JniRuntime.JavaObject for AsyncPlayer with fn static_class_name() {
  Some(b"android/media/AsyncPlayer")
}

///|
pub impl Eq for AsyncPlayer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AsyncPlayer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AsyncPlayer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AsyncPlayer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AsyncPlayer with Eq::{equal, not_equal}

///|
pub extend AsyncPlayer with Hash::{hash_combine, hash}

///|
pub extend AsyncPlayer with Show::{output, to_string}

///|
pub impl @debug.Debug for AsyncPlayer with fn to_repr(self) {
  @debug.Repr::opaque_("AsyncPlayer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AsyncPlayer with @debug.Debug::{to_repr}

///|
pub(open) trait IsAsyncPlayer {
  fn as_async_player(Self) -> AsyncPlayer
}

///|
pub impl IsAsyncPlayer for AsyncPlayer with fn as_async_player(self) {
  self
}

///|
pub extend AsyncPlayer with IsAsyncPlayer::{as_async_player}

///|
pub impl @JavaLang.IsObject for AsyncPlayer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AsyncPlayer with @JavaLang.IsObject::{as_object}

///|
let m_async_player__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AsyncPlayer", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Construct an AsyncPlayer object.
/// Docs: <https://developer.android.com/reference/android/media/AsyncPlayer#AsyncPlayer(java.lang.String)>
pub fn AsyncPlayer::new(tag : String) -> AsyncPlayer {
  let args = m_async_player__new.borrow_args(1)
  args.set_string(0, tag)
  let made = m_async_player__new.invoke_new(args)
  args.drop_locals()
  m_async_player__new.release_args()
  match made {
    Some(obj) => AsyncPlayer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AsyncPlayer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_async_player__play : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AsyncPlayer", b"play", b"(Landroid/content/Context;Landroid/net/Uri;ZI)V",
  false,
)

///|
/// Start playing the sound.
/// Docs: <https://developer.android.com/reference/android/media/AsyncPlayer#play(android.content.Context,%20android.net.Uri,%20boolean,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] AsyncPlayer::play(
  self : AsyncPlayer,
  context : T0,
  uri : T1,
  looping : Bool,
  stream : Int32,
) -> Unit {
  let args = m_async_player__play.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, looping)
  args.set_i32(3, stream)
  m_async_player__play.invoke_void(self.0, args)
  m_async_player__play.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_async_player__play_audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AsyncPlayer", b"play", b"(Landroid/content/Context;Landroid/net/Uri;ZLandroid/media/AudioAttributes;)V",
  false,
)

///|
/// Start playing the sound.
/// Docs: <https://developer.android.com/reference/android/media/AsyncPlayer#play(android.content.Context,%20android.net.Uri,%20boolean,%20android.media.AudioAttributes)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidNet.IsUri,
  T3 : IsAudioAttributes,
] AsyncPlayer::play_audio_attributes(
  self : AsyncPlayer,
  context : T0,
  uri : T1,
  looping : Bool,
  attributes : T3,
) -> Unit {
  let args = m_async_player__play_audio_attributes.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, looping)
  let held3 = attributes.as_audio_attributes().as_jobject()
  args.set_obj(3, held3)
  m_async_player__play_audio_attributes.invoke_void(self.0, args)
  m_async_player__play_audio_attributes.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
let m_async_player__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AsyncPlayer", b"stop", b"()V", false,
)

///|
/// Stop a previously played sound.
/// Docs: <https://developer.android.com/reference/android/media/AsyncPlayer#stop()>
pub fn AsyncPlayer::stop(self : AsyncPlayer) -> Unit {
  m_async_player__stop.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] AsyncPlayer::cast(obj : T) -> AsyncPlayer? {
  @JniRuntime.cast(obj.as_jobject())
}
