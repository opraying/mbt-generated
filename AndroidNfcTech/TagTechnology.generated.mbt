///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/TagTechnology>
/// java: android.nfc.tech.TagTechnology
pub struct TagTechnology(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TagTechnology with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TagTechnology with fn from_jobject(obj) {
  TagTechnology(obj)
}

///|
pub impl @JniRuntime.JavaObject for TagTechnology with fn static_class_name() {
  Some(b"android/nfc/tech/TagTechnology")
}

///|
pub impl Eq for TagTechnology with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TagTechnology with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TagTechnology with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TagTechnology with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TagTechnology with Eq::{equal, not_equal}

///|
pub extend TagTechnology with Hash::{hash_combine, hash}

///|
pub extend TagTechnology with Show::{output, to_string}

///|
pub impl @debug.Debug for TagTechnology with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TagTechnology",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TagTechnology with @debug.Debug::{to_repr}

///|
pub(open) trait IsTagTechnology {
  fn as_tag_technology(Self) -> TagTechnology
}

///|
pub impl IsTagTechnology for TagTechnology with fn as_tag_technology(self) {
  self
}

///|
pub extend TagTechnology with IsTagTechnology::{as_tag_technology}

///|
pub impl @JavaIo.IsCloseable for TagTechnology with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend TagTechnology with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for TagTechnology with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend TagTechnology with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for TagTechnology with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TagTechnology with @JavaLang.IsObject::{as_object}

///|
let m_tag_technology__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/TagTechnology", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/TagTechnology#close()>
pub fn TagTechnology::close(
  self : TagTechnology,
) -> Unit raise @JniRuntime.JniError {
  m_tag_technology__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_tag_technology__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/TagTechnology", b"connect", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/TagTechnology#connect()>
pub fn TagTechnology::connect(
  self : TagTechnology,
) -> Unit raise @JniRuntime.JniError {
  m_tag_technology__connect.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_tag_technology__is_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/TagTechnology", b"isConnected", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/TagTechnology#isConnected()>
pub fn TagTechnology::is_connected(self : TagTechnology) -> Bool {
  let value = m_tag_technology__is_connected.invoke_bool_0(self.0)
  value
}

///|
let m_tag_technology__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/TagTechnology", b"getTag", b"()Landroid/nfc/Tag;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/TagTechnology#getTag()>
pub fn TagTechnology::tag(self : TagTechnology) -> @AndroidNfc.Tag? {
  let value = m_tag_technology__tag.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNfc.Tag::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TagTechnology::cast(
  obj : T,
) -> TagTechnology? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.nfc.tech.TagTechnology`.
pub fn TagTechnology::implement(
  tag? : () -> @AndroidNfc.Tag? raise?,
  connect? : () -> Unit raise?,
  close? : () -> Unit raise?,
  is_connected? : () -> Bool raise?,
) -> TagTechnology raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/nfc/tech/TagTechnology"], (
    __sig,
    _args,
  ) => {
    if __sig == "getTag()Landroid/nfc/Tag;" {
      match tag {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
      }
    } else if __sig == "connect()V" {
      match connect {
        None => None
        Some(__cb) => {
          __cb()
          None
        }
      }
    } else if __sig == "close()V" {
      match close {
        None => None
        Some(__cb) => {
          __cb()
          None
        }
      }
    } else if __sig == "isConnected()Z" {
      match is_connected {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
      }
    } else {
      None
    }
  })
  TagTechnology::from_jobject(__proxy)
}
