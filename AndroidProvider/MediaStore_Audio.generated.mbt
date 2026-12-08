///|
/// Collection of all media with MIME type of `audio/*`.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio>
/// java: android.provider.MediaStore$Audio
pub struct MediaStore_Audio(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio with fn from_jobject(obj) {
  MediaStore_Audio(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio with fn static_class_name() {
  Some(b"android/provider/MediaStore$Audio")
}

///|
pub impl Eq for MediaStore_Audio with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Audio with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Audio with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Audio with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Audio with Eq::{equal, not_equal}

///|
pub extend MediaStore_Audio with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Audio with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Audio with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Audio",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Audio with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Audio {
  fn as_media_store_audio(Self) -> MediaStore_Audio
}

///|
pub impl IsMediaStore_Audio for MediaStore_Audio with fn as_media_store_audio(
  self,
) {
  self
}

///|
pub extend MediaStore_Audio with IsMediaStore_Audio::{as_media_store_audio}

///|
pub impl @JavaLang.IsObject for MediaStore_Audio with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio with @JavaLang.IsObject::{as_object}

///|
let m_media_store_audio__key_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Audio", b"keyFor", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Converts a user-visible string into a "key" that can be used for grouping, sorting, and searching.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio#keyFor(java.lang.String)>
pub fn MediaStore_Audio::key_for(name : String?) -> String? {
  let args = m_media_store_audio__key_for.borrow_args(1)
  args.set_string_opt(0, name)
  let value = m_media_store_audio__key_for.invoke_static_string(args)
  args.drop_locals()
  m_media_store_audio__key_for.release_args()
  value
}

///|
let m_media_store_audio__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Audio", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio#Audio()>
pub fn MediaStore_Audio::new() -> MediaStore_Audio {
  let made = m_media_store_audio__new.invoke_new_0()
  match made {
    Some(obj) => MediaStore_Audio::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaStore_Audio::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Audio::cast(
  obj : T,
) -> MediaStore_Audio? {
  @JniRuntime.cast(obj.as_jobject())
}
