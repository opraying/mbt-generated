///|
/// Base class for derived classes that want to save and restore their own state in `android.view.View#onSaveInstanceState()`.
/// Docs: <https://developer.android.com/reference/android/view/View.BaseSavedState>
/// java: android.view.View$BaseSavedState
pub struct View_BaseSavedState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View_BaseSavedState with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View_BaseSavedState with fn from_jobject(
  obj,
) {
  View_BaseSavedState(obj)
}

///|
pub impl @JniRuntime.JavaObject for View_BaseSavedState with fn static_class_name() {
  Some(b"android/view/View$BaseSavedState")
}

///|
pub impl Eq for View_BaseSavedState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for View_BaseSavedState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View_BaseSavedState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View_BaseSavedState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View_BaseSavedState with Eq::{equal, not_equal}

///|
pub extend View_BaseSavedState with Hash::{hash_combine, hash}

///|
pub extend View_BaseSavedState with Show::{output, to_string}

///|
pub impl @debug.Debug for View_BaseSavedState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "View_BaseSavedState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend View_BaseSavedState with @debug.Debug::{to_repr}

///|
pub(open) trait IsView_BaseSavedState {
  fn as_view_base_saved_state(Self) -> View_BaseSavedState
}

///|
pub impl IsView_BaseSavedState for View_BaseSavedState with fn as_view_base_saved_state(
  self,
) {
  self
}

///|
pub extend View_BaseSavedState with IsView_BaseSavedState::{
  as_view_base_saved_state,
}

///|
pub impl @AndroidOs.IsParcelable for View_BaseSavedState with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend View_BaseSavedState with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsAbsSavedState for View_BaseSavedState with fn as_abs_saved_state(
  self,
) {
  AbsSavedState::from_jobject(self.0)
}

///|
pub extend View_BaseSavedState with IsAbsSavedState::{as_abs_saved_state}

///|
pub impl @JavaLang.IsObject for View_BaseSavedState with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View_BaseSavedState with @JavaLang.IsObject::{as_object}

///|
let f_view_base_saved_state__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View$BaseSavedState", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/View$BaseSavedState;>;
/// Docs: <https://developer.android.com/reference/android/view/View.BaseSavedState#CREATOR>
pub fn View_BaseSavedState::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_view_base_saved_state__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_view_base_saved_state__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$BaseSavedState", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Constructor used when reading from a parcel.
/// Docs: <https://developer.android.com/reference/android/view/View.BaseSavedState#BaseSavedState(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] View_BaseSavedState::new(
  source : T,
) -> View_BaseSavedState {
  let made = m_view_base_saved_state__new.invoke_new_obj(
    source.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => View_BaseSavedState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      View_BaseSavedState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_base_saved_state__new_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$BaseSavedState", b"<init>", b"(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V",
  false,
)

///|
/// Constructor used when reading from a parcel using a given class loader.
/// Docs: <https://developer.android.com/reference/android/view/View.BaseSavedState#BaseSavedState(android.os.Parcel,%20java.lang.ClassLoader)>
pub fn[T0 : @AndroidOs.IsParcel, T1 : @JavaLang.IsClassLoader] View_BaseSavedState::new_class_loader(
  source : T0,
  loader : T1,
) -> View_BaseSavedState {
  let args = m_view_base_saved_state__new_class_loader.borrow_args(2)
  let held0 = source.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = loader.as_class_loader().as_jobject()
  args.set_obj(1, held1)
  let made = m_view_base_saved_state__new_class_loader.invoke_new(args)
  m_view_base_saved_state__new_class_loader.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => View_BaseSavedState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      View_BaseSavedState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_base_saved_state__new_parcelable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$BaseSavedState", b"<init>", b"(Landroid/os/Parcelable;)V",
  false,
)

///|
/// Constructor called by derived classes when creating their SavedState objects
/// Docs: <https://developer.android.com/reference/android/view/View.BaseSavedState#BaseSavedState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] View_BaseSavedState::new_parcelable(
  super_state : T,
) -> View_BaseSavedState {
  let made = m_view_base_saved_state__new_parcelable.invoke_new_obj(
    super_state.as_parcelable().as_jobject(),
  )
  match made {
    Some(obj) => View_BaseSavedState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      View_BaseSavedState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_base_saved_state__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$BaseSavedState", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View.BaseSavedState#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] View_BaseSavedState::write_to_parcel(
  self : View_BaseSavedState,
  out : T,
  flags : Int32,
) -> Unit {
  m_view_base_saved_state__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] View_BaseSavedState::cast(
  obj : T,
) -> View_BaseSavedState? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/view/AbsSavedState#getSuperState()>
pub fn View_BaseSavedState::super_state(
  self : View_BaseSavedState,
) -> @AndroidOs.Parcelable? {
  self.as_abs_saved_state().super_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/AbsSavedState#describeContents()>
pub fn View_BaseSavedState::describe_contents(
  self : View_BaseSavedState,
) -> Int32 {
  self.as_abs_saved_state().describe_contents()
}
