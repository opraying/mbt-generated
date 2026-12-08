///|
/// Interface definition for a callback to be invoked when the card checked state changes.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView.OnCheckedChangeListener>
/// java: com.google.android.material.card.MaterialCardView$OnCheckedChangeListener
pub struct MaterialCardView_OnCheckedChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MaterialCardView_OnCheckedChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MaterialCardView_OnCheckedChangeListener with fn from_jobject(
  obj,
) {
  MaterialCardView_OnCheckedChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MaterialCardView_OnCheckedChangeListener with fn static_class_name() {
  Some(
    b"com/google/android/material/card/MaterialCardView$OnCheckedChangeListener",
  )
}

///|
pub impl Eq for MaterialCardView_OnCheckedChangeListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MaterialCardView_OnCheckedChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MaterialCardView_OnCheckedChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MaterialCardView_OnCheckedChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MaterialCardView_OnCheckedChangeListener with Eq::{equal, not_equal}

///|
pub extend MaterialCardView_OnCheckedChangeListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MaterialCardView_OnCheckedChangeListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MaterialCardView_OnCheckedChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MaterialCardView_OnCheckedChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MaterialCardView_OnCheckedChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMaterialCardView_OnCheckedChangeListener {
  fn as_material_card_view_on_checked_change_listener(Self) -> MaterialCardView_OnCheckedChangeListener
}

///|
pub impl IsMaterialCardView_OnCheckedChangeListener for MaterialCardView_OnCheckedChangeListener with fn as_material_card_view_on_checked_change_listener(
  self,
) {
  self
}

///|
pub extend MaterialCardView_OnCheckedChangeListener with IsMaterialCardView_OnCheckedChangeListener::{
  as_material_card_view_on_checked_change_listener,
}

///|
pub impl @JavaLang.IsObject for MaterialCardView_OnCheckedChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MaterialCardView_OnCheckedChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_material_card_view_on_checked_change_listener__on_checked_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView$OnCheckedChangeListener", b"onCheckedChanged",
  b"(Lcom/google/android/material/card/MaterialCardView;Z)V", false,
)

///|
/// Called when the checked state of a compound button has changed.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView.OnCheckedChangeListener#onCheckedChanged(com.google.android.material.card.MaterialCardView,%20boolean)>
pub fn[T : IsMaterialCardView] MaterialCardView_OnCheckedChangeListener::on_checked_changed(
  self : MaterialCardView_OnCheckedChangeListener,
  card : T,
  is_checked : Bool,
) -> Unit {
  let args = m_material_card_view_on_checked_change_listener__on_checked_changed.borrow_args(
    2,
  )
  let held0 = card.as_material_card_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, is_checked)
  m_material_card_view_on_checked_change_listener__on_checked_changed.invoke_void(
    self.0,
    args,
  )
  m_material_card_view_on_checked_change_listener__on_checked_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] MaterialCardView_OnCheckedChangeListener::cast(
  obj : T,
) -> MaterialCardView_OnCheckedChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.card.MaterialCardView$OnCheckedChangeListener.onCheckedChanged`.
pub fn MaterialCardView_OnCheckedChangeListener::implement(
  on_checked_changed : (MaterialCardView?, Bool) -> Unit raise?,
) -> MaterialCardView_OnCheckedChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/card/MaterialCardView$OnCheckedChangeListener",
    ],
    (__sig, __args) => {
      if __sig ==
        "onCheckedChanged(Lcom/google/android/material/card/MaterialCardView;Z)V" &&
        __args.length() >= 2 {
        let __a0 : MaterialCardView? = match __args[0] {
          None => None
          Some(obj) => Some(MaterialCardView::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_bool(__args[1])
        on_checked_changed(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  MaterialCardView_OnCheckedChangeListener::from_jobject(__proxy)
}
