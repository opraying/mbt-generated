///|
/// This interface can be implemented by any collection-type view which has a notion of progressing through its set of children.
/// Docs: <https://developer.android.com/reference/android/widget/Advanceable>
/// java: android.widget.Advanceable
pub struct Advanceable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Advanceable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Advanceable with fn from_jobject(obj) {
  Advanceable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Advanceable with fn static_class_name() {
  Some(b"android/widget/Advanceable")
}

///|
pub impl Eq for Advanceable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Advanceable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Advanceable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Advanceable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Advanceable with Eq::{equal, not_equal}

///|
pub extend Advanceable with Hash::{hash_combine, hash}

///|
pub extend Advanceable with Show::{output, to_string}

///|
pub impl @debug.Debug for Advanceable with fn to_repr(self) {
  @debug.Repr::opaque_("Advanceable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Advanceable with @debug.Debug::{to_repr}

///|
pub(open) trait IsAdvanceable {
  fn as_advanceable(Self) -> Advanceable
}

///|
pub impl IsAdvanceable for Advanceable with fn as_advanceable(self) {
  self
}

///|
pub extend Advanceable with IsAdvanceable::{as_advanceable}

///|
pub impl @JavaLang.IsObject for Advanceable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Advanceable with @JavaLang.IsObject::{as_object}

///|
let m_advanceable__advance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Advanceable", b"advance", b"()V", false,
)

///|
/// Advances this collection, eg.
/// Docs: <https://developer.android.com/reference/android/widget/Advanceable#advance()>
pub fn Advanceable::advance(self : Advanceable) -> Unit {
  m_advanceable__advance.invoke_void_0(self.0)
}

///|
let m_advanceable__fyi_will_be_advanced_by_host_k_thx : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Advanceable", b"fyiWillBeAdvancedByHostKThx", b"()V", false,
)

///|
/// Called by the AppWidgetHost once before it begins to call advance(), allowing the collection to do any required setup.
/// Docs: <https://developer.android.com/reference/android/widget/Advanceable#fyiWillBeAdvancedByHostKThx()>
pub fn Advanceable::fyi_will_be_advanced_by_host_k_thx(
  self : Advanceable,
) -> Unit {
  m_advanceable__fyi_will_be_advanced_by_host_k_thx.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Advanceable::cast(obj : T) -> Advanceable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.Advanceable`.
pub fn Advanceable::implement(
  advance? : () -> Unit raise?,
  fyi_will_be_advanced_by_host_k_thx? : () -> Unit raise?,
) -> Advanceable raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/widget/Advanceable"], (
    __sig,
    _args,
  ) => {
    if __sig == "advance()V" {
      match advance {
        None => None
        Some(__cb) => {
          __cb()
          None
        }
      }
    } else if __sig == "fyiWillBeAdvancedByHostKThx()V" {
      match fyi_will_be_advanced_by_host_k_thx {
        None => None
        Some(__cb) => {
          __cb()
          None
        }
      }
    } else {
      None
    }
  })
  Advanceable::from_jobject(__proxy)
}
