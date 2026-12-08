///|
/// User interface state that is stored by NavigationView for implementing onSaveInstanceState().
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationView.SavedState>
/// java: com.google.android.material.navigation.NavigationView$SavedState
pub struct NavigationView_SavedState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationView_SavedState with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationView_SavedState with fn from_jobject(
  obj,
) {
  NavigationView_SavedState(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationView_SavedState with fn static_class_name() {
  Some(b"com/google/android/material/navigation/NavigationView$SavedState")
}

///|
pub impl Eq for NavigationView_SavedState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationView_SavedState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationView_SavedState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationView_SavedState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationView_SavedState with Eq::{equal, not_equal}

///|
pub extend NavigationView_SavedState with Hash::{hash_combine, hash}

///|
pub extend NavigationView_SavedState with Show::{output, to_string}

///|
pub impl @debug.Debug for NavigationView_SavedState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NavigationView_SavedState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationView_SavedState with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationView_SavedState {
  fn as_navigation_view_saved_state(Self) -> NavigationView_SavedState
}

///|
pub impl IsNavigationView_SavedState for NavigationView_SavedState with fn as_navigation_view_saved_state(
  self,
) {
  self
}

///|
pub extend NavigationView_SavedState with IsNavigationView_SavedState::{
  as_navigation_view_saved_state,
}

///|
pub impl @AndroidOs.IsParcelable for NavigationView_SavedState with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend NavigationView_SavedState with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @AndroidxCustomviewView.IsAbsSavedState for NavigationView_SavedState with fn as_abs_saved_state(
  self,
) {
  @AndroidxCustomviewView.AbsSavedState::from_jobject(self.0)
}

///|
pub extend NavigationView_SavedState with @AndroidxCustomviewView.IsAbsSavedState::{
  as_abs_saved_state,
}

///|
pub impl @JavaLang.IsObject for NavigationView_SavedState with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NavigationView_SavedState with @JavaLang.IsObject::{as_object}

///|
let f_navigation_view_saved_state__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"com/google/android/material/navigation/NavigationView$SavedState", b"CREATOR",
  b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Lcom/google/android/material/navigation/NavigationView$SavedState;>;
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationView.SavedState#CREATOR>
pub fn NavigationView_SavedState::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
]? {
  match f_navigation_view_saved_state__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
let f_navigation_view_saved_state__menu_state : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"com/google/android/material/navigation/NavigationView$SavedState", b"menuState",
  b"Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationView.SavedState#menuState>
pub fn NavigationView_SavedState::get_menu_state(
  self : NavigationView_SavedState,
) -> @AndroidOs.Bundle? {
  match f_navigation_view_saved_state__menu_state.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn NavigationView_SavedState::set_menu_state(
  self : NavigationView_SavedState,
  value : @AndroidOs.Bundle?,
) -> Unit {
  f_navigation_view_saved_state__menu_state.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let m_navigation_view_saved_state__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationView$SavedState", b"<init>",
  b"(Landroid/os/Parcelable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationView.SavedState#SavedState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] NavigationView_SavedState::new(
  super_state : T,
) -> NavigationView_SavedState {
  let made = m_navigation_view_saved_state__new.invoke_new_obj(
    super_state.as_parcelable().as_jobject(),
  )
  match made {
    Some(obj) => NavigationView_SavedState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NavigationView_SavedState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_navigation_view_saved_state__new_parcel_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationView$SavedState", b"<init>",
  b"(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationView.SavedState#SavedState(android.os.Parcel,%20java.lang.ClassLoader)>
pub fn[T0 : @AndroidOs.IsParcel, T1 : @JavaLang.IsClassLoader] NavigationView_SavedState::new_parcel_class_loader(
  in_ : T0,
  loader : T1?,
) -> NavigationView_SavedState {
  let args = m_navigation_view_saved_state__new_parcel_class_loader.borrow_args(
    2,
  )
  let held0 = in_.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_navigation_view_saved_state__new_parcel_class_loader.invoke_new(
    args,
  )
  m_navigation_view_saved_state__new_parcel_class_loader.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NavigationView_SavedState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NavigationView_SavedState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_navigation_view_saved_state__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationView$SavedState", b"writeToParcel",
  b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationView.SavedState#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] NavigationView_SavedState::write_to_parcel(
  self : NavigationView_SavedState,
  dest : T,
  flags : Int32,
) -> Unit {
  m_navigation_view_saved_state__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NavigationView_SavedState::cast(
  obj : T,
) -> NavigationView_SavedState? {
  @JniRuntime.cast(obj.as_jobject())
}
