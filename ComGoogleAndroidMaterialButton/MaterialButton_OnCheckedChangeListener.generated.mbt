///|
/// Interface definition for a callback to be invoked when the button checked state changes.
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButton.OnCheckedChangeListener>
/// java: com.google.android.material.button.MaterialButton$OnCheckedChangeListener
pub struct MaterialButton_OnCheckedChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MaterialButton_OnCheckedChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MaterialButton_OnCheckedChangeListener with fn from_jobject(
  obj,
) {
  MaterialButton_OnCheckedChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MaterialButton_OnCheckedChangeListener with fn static_class_name() {
  Some(
    b"com/google/android/material/button/MaterialButton$OnCheckedChangeListener",
  )
}

///|
pub impl Eq for MaterialButton_OnCheckedChangeListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MaterialButton_OnCheckedChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MaterialButton_OnCheckedChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MaterialButton_OnCheckedChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MaterialButton_OnCheckedChangeListener with Eq::{equal, not_equal}

///|
pub extend MaterialButton_OnCheckedChangeListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MaterialButton_OnCheckedChangeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MaterialButton_OnCheckedChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MaterialButton_OnCheckedChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MaterialButton_OnCheckedChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMaterialButton_OnCheckedChangeListener {
  fn as_material_button_on_checked_change_listener(Self) -> MaterialButton_OnCheckedChangeListener
}

///|
pub impl IsMaterialButton_OnCheckedChangeListener for MaterialButton_OnCheckedChangeListener with fn as_material_button_on_checked_change_listener(
  self,
) {
  self
}

///|
pub extend MaterialButton_OnCheckedChangeListener with IsMaterialButton_OnCheckedChangeListener::{
  as_material_button_on_checked_change_listener,
}

///|
pub impl @JavaLang.IsObject for MaterialButton_OnCheckedChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MaterialButton_OnCheckedChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_material_button_on_checked_change_listener__on_checked_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/button/MaterialButton$OnCheckedChangeListener", b"onCheckedChanged",
  b"(Lcom/google/android/material/button/MaterialButton;Z)V", false,
)

///|
/// Called when the checked state of a MaterialButton has changed.
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButton.OnCheckedChangeListener#onCheckedChanged(com.google.android.material.button.MaterialButton,%20boolean)>
pub fn[T : IsMaterialButton] MaterialButton_OnCheckedChangeListener::on_checked_changed(
  self : MaterialButton_OnCheckedChangeListener,
  button : T,
  is_checked : Bool,
) -> Unit {
  let args = m_material_button_on_checked_change_listener__on_checked_changed.borrow_args(
    2,
  )
  let held0 = button.as_material_button().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, is_checked)
  m_material_button_on_checked_change_listener__on_checked_changed.invoke_void(
    self.0,
    args,
  )
  m_material_button_on_checked_change_listener__on_checked_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] MaterialButton_OnCheckedChangeListener::cast(
  obj : T,
) -> MaterialButton_OnCheckedChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.button.MaterialButton$OnCheckedChangeListener.onCheckedChanged`.
pub fn MaterialButton_OnCheckedChangeListener::implement(
  on_checked_changed : (MaterialButton?, Bool) -> Unit raise?,
) -> MaterialButton_OnCheckedChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/button/MaterialButton$OnCheckedChangeListener",
    ],
    (__sig, __args) => {
      if __sig ==
        "onCheckedChanged(Lcom/google/android/material/button/MaterialButton;Z)V" &&
        __args.length() >= 2 {
        let __a0 : MaterialButton? = match __args[0] {
          None => None
          Some(obj) => Some(MaterialButton::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_bool(__args[1])
        on_checked_changed(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  MaterialButton_OnCheckedChangeListener::from_jobject(__proxy)
}
