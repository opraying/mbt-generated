///|
/// Defines an extension for views that make them checkable.
/// Docs: <https://developer.android.com/reference/android/widget/Checkable>
/// java: android.widget.Checkable
pub struct Checkable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Checkable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Checkable with fn from_jobject(obj) {
  Checkable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Checkable with fn static_class_name() {
  Some(b"android/widget/Checkable")
}

///|
pub impl Eq for Checkable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Checkable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Checkable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Checkable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Checkable with Eq::{equal, not_equal}

///|
pub extend Checkable with Hash::{hash_combine, hash}

///|
pub extend Checkable with Show::{output, to_string}

///|
pub impl @debug.Debug for Checkable with fn to_repr(self) {
  @debug.Repr::opaque_("Checkable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Checkable with @debug.Debug::{to_repr}

///|
pub(open) trait IsCheckable {
  fn as_checkable(Self) -> Checkable
}

///|
pub impl IsCheckable for Checkable with fn as_checkable(self) {
  self
}

///|
pub extend Checkable with IsCheckable::{as_checkable}

///|
pub impl @JavaLang.IsObject for Checkable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Checkable with @JavaLang.IsObject::{as_object}

///|
let m_checkable__is_checked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Checkable", b"isChecked", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/Checkable#isChecked()>
pub fn Checkable::is_checked(self : Checkable) -> Bool {
  let value = m_checkable__is_checked.invoke_bool_0(self.0)
  value
}

///|
let m_checkable__set_checked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Checkable", b"setChecked", b"(Z)V", false,
)

///|
/// Change the checked state of the view
/// Docs: <https://developer.android.com/reference/android/widget/Checkable#setChecked(boolean)>
pub fn Checkable::set_checked(self : Checkable, checked : Bool) -> Unit {
  m_checkable__set_checked.invoke_void_bool(self.0, checked)
}

///|
let m_checkable__toggle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Checkable", b"toggle", b"()V", false,
)

///|
/// Change the checked state of the view to the inverse of its current state
/// Docs: <https://developer.android.com/reference/android/widget/Checkable#toggle()>
pub fn Checkable::toggle(self : Checkable) -> Unit {
  m_checkable__toggle.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Checkable::cast(obj : T) -> Checkable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.Checkable`.
pub fn Checkable::implement(
  set_checked? : (Bool) -> Unit raise?,
  is_checked? : () -> Bool raise?,
  toggle? : () -> Unit raise?,
) -> Checkable raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/widget/Checkable"], (
    __sig,
    __args,
  ) => {
    if __sig == "setChecked(Z)V" && __args.length() >= 1 {
      match set_checked {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_bool(__args[0])
          __cb(__a0)
          None
        }
      }
    } else if __sig == "isChecked()Z" {
      match is_checked {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
      }
    } else if __sig == "toggle()V" {
      match toggle {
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
  Checkable::from_jobject(__proxy)
}
