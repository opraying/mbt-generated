///|
/// Interface definition for a callback to be invoked when a `MaterialButton` is checked or unchecked in this group.
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButtonToggleGroup.OnButtonCheckedListener>
/// java: com.google.android.material.button.MaterialButtonToggleGroup$OnButtonCheckedListener
pub struct MaterialButtonToggleGroup_OnButtonCheckedListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for MaterialButtonToggleGroup_OnButtonCheckedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MaterialButtonToggleGroup_OnButtonCheckedListener with fn from_jobject(
  obj,
) {
  MaterialButtonToggleGroup_OnButtonCheckedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MaterialButtonToggleGroup_OnButtonCheckedListener with fn static_class_name() {
  Some(
    b"com/google/android/material/button/MaterialButtonToggleGroup$OnButtonCheckedListener",
  )
}

///|
pub impl Eq for MaterialButtonToggleGroup_OnButtonCheckedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MaterialButtonToggleGroup_OnButtonCheckedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MaterialButtonToggleGroup_OnButtonCheckedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MaterialButtonToggleGroup_OnButtonCheckedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MaterialButtonToggleGroup_OnButtonCheckedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend MaterialButtonToggleGroup_OnButtonCheckedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MaterialButtonToggleGroup_OnButtonCheckedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MaterialButtonToggleGroup_OnButtonCheckedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MaterialButtonToggleGroup_OnButtonCheckedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MaterialButtonToggleGroup_OnButtonCheckedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsMaterialButtonToggleGroup_OnButtonCheckedListener {
  fn as_material_button_toggle_group_on_button_checked_listener(Self) -> MaterialButtonToggleGroup_OnButtonCheckedListener
}

///|
pub impl IsMaterialButtonToggleGroup_OnButtonCheckedListener for MaterialButtonToggleGroup_OnButtonCheckedListener with fn as_material_button_toggle_group_on_button_checked_listener(
  self,
) {
  self
}

///|
pub extend MaterialButtonToggleGroup_OnButtonCheckedListener with IsMaterialButtonToggleGroup_OnButtonCheckedListener::{
  as_material_button_toggle_group_on_button_checked_listener,
}

///|
pub impl @JavaLang.IsObject for MaterialButtonToggleGroup_OnButtonCheckedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MaterialButtonToggleGroup_OnButtonCheckedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_material_button_toggle_group_on_button_checked_listener__on_button_checked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/button/MaterialButtonToggleGroup$OnButtonCheckedListener",
  b"onButtonChecked", b"(Lcom/google/android/material/button/MaterialButtonToggleGroup;IZ)V",
  false,
)

///|
/// Called when a `MaterialButton` in this group is checked or unchecked.
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButtonToggleGroup.OnButtonCheckedListener#onButtonChecked(com.google.android.material.button.MaterialButtonToggleGroup,%20int,%20boolean)>
pub fn[T : IsMaterialButtonToggleGroup] MaterialButtonToggleGroup_OnButtonCheckedListener::on_button_checked(
  self : MaterialButtonToggleGroup_OnButtonCheckedListener,
  group : T,
  checked_id : Int32,
  is_checked : Bool,
) -> Unit {
  let args = m_material_button_toggle_group_on_button_checked_listener__on_button_checked.borrow_args(
    3,
  )
  let held0 = group.as_material_button_toggle_group().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, checked_id)
  args.set_bool(2, is_checked)
  m_material_button_toggle_group_on_button_checked_listener__on_button_checked.invoke_void(
    self.0,
    args,
  )
  m_material_button_toggle_group_on_button_checked_listener__on_button_checked.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] MaterialButtonToggleGroup_OnButtonCheckedListener::cast(
  obj : T,
) -> MaterialButtonToggleGroup_OnButtonCheckedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.button.MaterialButtonToggleGroup$OnButtonCheckedListener.onButtonChecked`.
pub fn MaterialButtonToggleGroup_OnButtonCheckedListener::implement(
  on_button_checked : (MaterialButtonToggleGroup?, Int32, Bool) -> Unit raise?,
) -> MaterialButtonToggleGroup_OnButtonCheckedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/button/MaterialButtonToggleGroup$OnButtonCheckedListener",
    ],
    (__sig, __args) => {
      if __sig ==
        "onButtonChecked(Lcom/google/android/material/button/MaterialButtonToggleGroup;IZ)V" &&
        __args.length() >= 3 {
        let __a0 : MaterialButtonToggleGroup? = match __args[0] {
          None => None
          Some(obj) => Some(MaterialButtonToggleGroup::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_bool(__args[2])
        on_button_checked(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  MaterialButtonToggleGroup_OnButtonCheckedListener::from_jobject(__proxy)
}
