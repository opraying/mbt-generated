///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/Toolbar.SavedState>
/// java: androidx.appcompat.widget.Toolbar$SavedState
pub struct Toolbar_SavedState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Toolbar_SavedState with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Toolbar_SavedState with fn from_jobject(obj) {
  Toolbar_SavedState(obj)
}

///|
pub impl @JniRuntime.JavaObject for Toolbar_SavedState with fn static_class_name() {
  Some(b"androidx/appcompat/widget/Toolbar$SavedState")
}

///|
pub impl Eq for Toolbar_SavedState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Toolbar_SavedState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Toolbar_SavedState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Toolbar_SavedState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Toolbar_SavedState with Eq::{equal, not_equal}

///|
pub extend Toolbar_SavedState with Hash::{hash_combine, hash}

///|
pub extend Toolbar_SavedState with Show::{output, to_string}

///|
pub impl @debug.Debug for Toolbar_SavedState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Toolbar_SavedState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Toolbar_SavedState with @debug.Debug::{to_repr}

///|
pub(open) trait IsToolbar_SavedState {
  fn as_toolbar_saved_state(Self) -> Toolbar_SavedState
}

///|
pub impl IsToolbar_SavedState for Toolbar_SavedState with fn as_toolbar_saved_state(
  self,
) {
  self
}

///|
pub extend Toolbar_SavedState with IsToolbar_SavedState::{
  as_toolbar_saved_state,
}

///|
pub impl @AndroidOs.IsParcelable for Toolbar_SavedState with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Toolbar_SavedState with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidxCustomviewView.IsAbsSavedState for Toolbar_SavedState with fn as_abs_saved_state(
  self,
) {
  @AndroidxCustomviewView.AbsSavedState::from_jobject(self.0)
}

///|
pub extend Toolbar_SavedState with @AndroidxCustomviewView.IsAbsSavedState::{
  as_abs_saved_state,
}

///|
pub impl @JavaLang.IsObject for Toolbar_SavedState with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Toolbar_SavedState with @JavaLang.IsObject::{as_object}

///|
let f_toolbar_saved_state__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/widget/Toolbar$SavedState", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroidx/appcompat/widget/Toolbar$SavedState;>;
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/Toolbar.SavedState#CREATOR>
pub fn Toolbar_SavedState::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
]? {
  match f_toolbar_saved_state__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
let m_toolbar_saved_state__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/Toolbar$SavedState", b"<init>", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/Toolbar.SavedState#SavedState(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] Toolbar_SavedState::new(
  source : T,
) -> Toolbar_SavedState {
  let made = m_toolbar_saved_state__new.invoke_new_obj(
    source.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => Toolbar_SavedState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Toolbar_SavedState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_toolbar_saved_state__new_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/Toolbar$SavedState", b"<init>", b"(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/Toolbar.SavedState#SavedState(android.os.Parcel,%20java.lang.ClassLoader)>
pub fn[T0 : @AndroidOs.IsParcel, T1 : @JavaLang.IsClassLoader] Toolbar_SavedState::new_class_loader(
  source : T0,
  loader : T1,
) -> Toolbar_SavedState {
  let args = m_toolbar_saved_state__new_class_loader.borrow_args(2)
  let held0 = source.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = loader.as_class_loader().as_jobject()
  args.set_obj(1, held1)
  let made = m_toolbar_saved_state__new_class_loader.invoke_new(args)
  m_toolbar_saved_state__new_class_loader.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Toolbar_SavedState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Toolbar_SavedState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_toolbar_saved_state__new_parcelable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/Toolbar$SavedState", b"<init>", b"(Landroid/os/Parcelable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/Toolbar.SavedState#SavedState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] Toolbar_SavedState::new_parcelable(
  super_state : T,
) -> Toolbar_SavedState {
  let made = m_toolbar_saved_state__new_parcelable.invoke_new_obj(
    super_state.as_parcelable().as_jobject(),
  )
  match made {
    Some(obj) => Toolbar_SavedState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Toolbar_SavedState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_toolbar_saved_state__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/Toolbar$SavedState", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/Toolbar.SavedState#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Toolbar_SavedState::write_to_parcel(
  self : Toolbar_SavedState,
  out : T,
  flags : Int32,
) -> Unit {
  m_toolbar_saved_state__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Toolbar_SavedState::cast(
  obj : T,
) -> Toolbar_SavedState? {
  @JniRuntime.cast(obj.as_jobject())
}
