///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Token>
/// java: android.media.session.MediaSession$Token
pub struct MediaSession_Token(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaSession_Token with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaSession_Token with fn from_jobject(obj) {
  MediaSession_Token(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaSession_Token with fn static_class_name() {
  Some(b"android/media/session/MediaSession$Token")
}

///|
pub impl Eq for MediaSession_Token with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaSession_Token with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaSession_Token with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaSession_Token with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaSession_Token with Eq::{equal, not_equal}

///|
pub extend MediaSession_Token with Hash::{hash_combine, hash}

///|
pub extend MediaSession_Token with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaSession_Token with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaSession_Token",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaSession_Token with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaSession_Token {
  fn as_media_session_token(Self) -> MediaSession_Token
}

///|
pub impl IsMediaSession_Token for MediaSession_Token with fn as_media_session_token(
  self,
) {
  self
}

///|
pub extend MediaSession_Token with IsMediaSession_Token::{
  as_media_session_token,
}

///|
pub impl @AndroidOs.IsParcelable for MediaSession_Token with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend MediaSession_Token with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for MediaSession_Token with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaSession_Token with @JavaLang.IsObject::{as_object}

///|
let f_media_session_token__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/session/MediaSession$Token", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/session/MediaSession$Token;>;
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Token#CREATOR>
pub fn MediaSession_Token::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_media_session_token__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_media_session_token__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Token", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Token#describeContents()>
pub fn MediaSession_Token::describe_contents(
  self : MediaSession_Token,
) -> Int32 {
  let value = m_media_session_token__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_media_session_token__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Token", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Token#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaSession_Token::equals(
  self : MediaSession_Token,
  obj : T,
) -> Bool {
  let value = m_media_session_token__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_media_session_token__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Token", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Token#hashCode()>
pub fn MediaSession_Token::hash_code(self : MediaSession_Token) -> Int32 {
  let value = m_media_session_token__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_media_session_token__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Token", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Token#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] MediaSession_Token::write_to_parcel(
  self : MediaSession_Token,
  dest : T,
  flags : Int32,
) -> Unit {
  m_media_session_token__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaSession_Token::cast(
  obj : T,
) -> MediaSession_Token? {
  @JniRuntime.cast(obj.as_jobject())
}
