///|
/// A `Parcelable` implementation that should be used by inheritance hierarchies to ensure the state of all classes along the chain is saved.
/// Docs: <https://developer.android.com/reference/android/view/AbsSavedState>
/// java: android.view.AbsSavedState
pub struct AbsSavedState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AbsSavedState with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AbsSavedState with fn from_jobject(obj) {
  AbsSavedState(obj)
}

///|
pub impl @JniRuntime.JavaObject for AbsSavedState with fn static_class_name() {
  Some(b"android/view/AbsSavedState")
}

///|
pub impl Eq for AbsSavedState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AbsSavedState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AbsSavedState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbsSavedState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbsSavedState with Eq::{equal, not_equal}

///|
pub extend AbsSavedState with Hash::{hash_combine, hash}

///|
pub extend AbsSavedState with Show::{output, to_string}

///|
pub impl @debug.Debug for AbsSavedState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AbsSavedState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbsSavedState with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbsSavedState {
  fn as_abs_saved_state(Self) -> AbsSavedState
}

///|
pub impl IsAbsSavedState for AbsSavedState with fn as_abs_saved_state(self) {
  self
}

///|
pub extend AbsSavedState with IsAbsSavedState::{as_abs_saved_state}

///|
pub impl @AndroidOs.IsParcelable for AbsSavedState with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AbsSavedState with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for AbsSavedState with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbsSavedState with @JavaLang.IsObject::{as_object}

///|
let f_abs_saved_state__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/AbsSavedState", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/AbsSavedState;>;
/// Docs: <https://developer.android.com/reference/android/view/AbsSavedState#CREATOR>
pub fn AbsSavedState::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_abs_saved_state__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_abs_saved_state__empty_state : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/AbsSavedState", b"EMPTY_STATE", b"Landroid/view/AbsSavedState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/AbsSavedState#EMPTY_STATE>
pub fn AbsSavedState::get_empty_state() -> AbsSavedState? {
  match f_abs_saved_state__empty_state.get_static_obj() {
    None => None
    Some(obj) => Some(AbsSavedState::from_jobject(obj))
  }
}

///|
let m_abs_saved_state__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/AbsSavedState", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/AbsSavedState#describeContents()>
pub fn AbsSavedState::describe_contents(self : AbsSavedState) -> Int32 {
  let value = m_abs_saved_state__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_abs_saved_state__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/AbsSavedState", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Constructor used when reading from a parcel.
/// Docs: <https://developer.android.com/reference/android/view/AbsSavedState#AbsSavedState(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] AbsSavedState::new(source : T) -> AbsSavedState {
  let made = m_abs_saved_state__new.invoke_new_obj(
    source.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => AbsSavedState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbsSavedState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_abs_saved_state__new_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/AbsSavedState", b"<init>", b"(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V",
  false,
)

///|
/// Constructor used when reading from a parcel using a given class loader.
/// Docs: <https://developer.android.com/reference/android/view/AbsSavedState#AbsSavedState(android.os.Parcel,%20java.lang.ClassLoader)>
pub fn[T0 : @AndroidOs.IsParcel, T1 : @JavaLang.IsClassLoader] AbsSavedState::new_class_loader(
  source : T0,
  loader : T1,
) -> AbsSavedState {
  let args = m_abs_saved_state__new_class_loader.borrow_args(2)
  let held0 = source.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = loader.as_class_loader().as_jobject()
  args.set_obj(1, held1)
  let made = m_abs_saved_state__new_class_loader.invoke_new(args)
  m_abs_saved_state__new_class_loader.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AbsSavedState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbsSavedState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_abs_saved_state__new_parcelable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/AbsSavedState", b"<init>", b"(Landroid/os/Parcelable;)V", false,
)

///|
/// Constructor called by derived classes when creating their SavedState objects
/// Docs: <https://developer.android.com/reference/android/view/AbsSavedState#AbsSavedState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] AbsSavedState::new_parcelable(
  super_state : T,
) -> AbsSavedState {
  let made = m_abs_saved_state__new_parcelable.invoke_new_obj(
    super_state.as_parcelable().as_jobject(),
  )
  match made {
    Some(obj) => AbsSavedState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbsSavedState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_abs_saved_state__super_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/AbsSavedState", b"getSuperState", b"()Landroid/os/Parcelable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/AbsSavedState#getSuperState()>
pub fn AbsSavedState::super_state(
  self : AbsSavedState,
) -> @AndroidOs.Parcelable? {
  let value = m_abs_saved_state__super_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
let m_abs_saved_state__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/AbsSavedState", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/AbsSavedState#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AbsSavedState::write_to_parcel(
  self : AbsSavedState,
  dest : T,
  flags : Int32,
) -> Unit {
  m_abs_saved_state__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AbsSavedState::cast(
  obj : T,
) -> AbsSavedState? {
  @JniRuntime.cast(obj.as_jobject())
}
