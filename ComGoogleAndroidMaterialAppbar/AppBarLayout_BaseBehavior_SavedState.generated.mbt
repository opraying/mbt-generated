///|
/// A `Parcelable` implementation for `AppBarLayout`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior.SavedState>
/// java: com.google.android.material.appbar.AppBarLayout$BaseBehavior$SavedState
pub struct AppBarLayout_BaseBehavior_SavedState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_BaseBehavior_SavedState with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_BaseBehavior_SavedState with fn from_jobject(
  obj,
) {
  AppBarLayout_BaseBehavior_SavedState(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_BaseBehavior_SavedState with fn static_class_name() {
  Some(
    b"com/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState",
  )
}

///|
pub impl Eq for AppBarLayout_BaseBehavior_SavedState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppBarLayout_BaseBehavior_SavedState with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppBarLayout_BaseBehavior_SavedState with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppBarLayout_BaseBehavior_SavedState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppBarLayout_BaseBehavior_SavedState with Eq::{equal, not_equal}

///|
pub extend AppBarLayout_BaseBehavior_SavedState with Hash::{hash_combine, hash}

///|
pub extend AppBarLayout_BaseBehavior_SavedState with Show::{output, to_string}

///|
pub impl @debug.Debug for AppBarLayout_BaseBehavior_SavedState with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AppBarLayout_BaseBehavior_SavedState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppBarLayout_BaseBehavior_SavedState with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppBarLayout_BaseBehavior_SavedState {
  fn as_app_bar_layout_base_behavior_saved_state(Self) -> AppBarLayout_BaseBehavior_SavedState
}

///|
pub impl IsAppBarLayout_BaseBehavior_SavedState for AppBarLayout_BaseBehavior_SavedState with fn as_app_bar_layout_base_behavior_saved_state(
  self,
) {
  self
}

///|
pub extend AppBarLayout_BaseBehavior_SavedState with IsAppBarLayout_BaseBehavior_SavedState::{
  as_app_bar_layout_base_behavior_saved_state,
}

///|
pub impl @AndroidOs.IsParcelable for AppBarLayout_BaseBehavior_SavedState with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AppBarLayout_BaseBehavior_SavedState with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @AndroidxCustomviewView.IsAbsSavedState for AppBarLayout_BaseBehavior_SavedState with fn as_abs_saved_state(
  self,
) {
  @AndroidxCustomviewView.AbsSavedState::from_jobject(self.0)
}

///|
pub extend AppBarLayout_BaseBehavior_SavedState with @AndroidxCustomviewView.IsAbsSavedState::{
  as_abs_saved_state,
}

///|
pub impl @JavaLang.IsObject for AppBarLayout_BaseBehavior_SavedState with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppBarLayout_BaseBehavior_SavedState with @JavaLang.IsObject::{
  as_object,
}

///|
let f_app_bar_layout_base_behavior_saved_state__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState", b"CREATOR",
  b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;>;
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior.SavedState#CREATOR>
pub fn AppBarLayout_BaseBehavior_SavedState::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
]? {
  match f_app_bar_layout_base_behavior_saved_state__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
let m_app_bar_layout_base_behavior_saved_state__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState", b"<init>",
  b"(Landroid/os/Parcelable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior.SavedState#SavedState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] AppBarLayout_BaseBehavior_SavedState::new(
  super_state : T,
) -> AppBarLayout_BaseBehavior_SavedState {
  let made = m_app_bar_layout_base_behavior_saved_state__new.invoke_new_obj(
    super_state.as_parcelable().as_jobject(),
  )
  match made {
    Some(obj) => AppBarLayout_BaseBehavior_SavedState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppBarLayout_BaseBehavior_SavedState::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_app_bar_layout_base_behavior_saved_state__new_parcel_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState", b"<init>",
  b"(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior.SavedState#SavedState(android.os.Parcel,%20java.lang.ClassLoader)>
pub fn[T0 : @AndroidOs.IsParcel, T1 : @JavaLang.IsClassLoader] AppBarLayout_BaseBehavior_SavedState::new_parcel_class_loader(
  source : T0,
  loader : T1,
) -> AppBarLayout_BaseBehavior_SavedState {
  let args = m_app_bar_layout_base_behavior_saved_state__new_parcel_class_loader.borrow_args(
    2,
  )
  let held0 = source.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = loader.as_class_loader().as_jobject()
  args.set_obj(1, held1)
  let made = m_app_bar_layout_base_behavior_saved_state__new_parcel_class_loader.invoke_new(
    args,
  )
  m_app_bar_layout_base_behavior_saved_state__new_parcel_class_loader.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AppBarLayout_BaseBehavior_SavedState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppBarLayout_BaseBehavior_SavedState::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_app_bar_layout_base_behavior_saved_state__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState", b"writeToParcel",
  b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior.SavedState#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AppBarLayout_BaseBehavior_SavedState::write_to_parcel(
  self : AppBarLayout_BaseBehavior_SavedState,
  dest : T,
  flags : Int32,
) -> Unit {
  m_app_bar_layout_base_behavior_saved_state__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AppBarLayout_BaseBehavior_SavedState::cast(
  obj : T,
) -> AppBarLayout_BaseBehavior_SavedState? {
  @JniRuntime.cast(obj.as_jobject())
}
