///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/IconHelper>
/// java: androidx.wear.watchface.style.IconHelper
pub struct IconHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IconHelper with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IconHelper with fn from_jobject(obj) {
  IconHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for IconHelper with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/IconHelper")
}

///|
pub impl Eq for IconHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IconHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IconHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IconHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IconHelper with Eq::{equal, not_equal}

///|
pub extend IconHelper with Hash::{hash_combine, hash}

///|
pub extend IconHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for IconHelper with fn to_repr(self) {
  @debug.Repr::opaque_("IconHelper", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IconHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsIconHelper {
  fn as_icon_helper(Self) -> IconHelper
}

///|
pub impl IsIconHelper for IconHelper with fn as_icon_helper(self) {
  self
}

///|
pub extend IconHelper with IsIconHelper::{as_icon_helper}

///|
pub impl @JavaLang.IsObject for IconHelper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IconHelper with @JavaLang.IsObject::{as_object}

///|
let f_icon_helper__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/IconHelper", b"Companion", b"Landroidx/wear/watchface/style/IconHelper$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/IconHelper#Companion>
pub fn IconHelper::get_companion() -> IconHelper_Companion {
  match f_icon_helper__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      IconHelper_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IconHelper_Companion::from_jobject(obj)
  }
}

///|
let m_icon_helper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/IconHelper", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/IconHelper#IconHelper()>
pub fn IconHelper::new() -> IconHelper {
  let made = m_icon_helper__new.invoke_new_0()
  match made {
    Some(obj) => IconHelper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IconHelper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IconHelper::cast(obj : T) -> IconHelper? {
  @JniRuntime.cast(obj.as_jobject())
}
