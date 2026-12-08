///|
/// Describes the source of some work that may be done by someone else.
/// Docs: <https://developer.android.com/reference/android/os/WorkSource>
/// java: android.os.WorkSource
pub struct WorkSource(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkSource with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkSource with fn from_jobject(obj) {
  WorkSource(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkSource with fn static_class_name() {
  Some(b"android/os/WorkSource")
}

///|
pub impl Eq for WorkSource with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkSource with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkSource with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkSource with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkSource with Eq::{equal, not_equal}

///|
pub extend WorkSource with Hash::{hash_combine, hash}

///|
pub extend WorkSource with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkSource with fn to_repr(self) {
  @debug.Repr::opaque_("WorkSource", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WorkSource with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkSource {
  fn as_work_source(Self) -> WorkSource
}

///|
pub impl IsWorkSource for WorkSource with fn as_work_source(self) {
  self
}

///|
pub extend WorkSource with IsWorkSource::{as_work_source}

///|
pub impl IsParcelable for WorkSource with fn as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

///|
pub extend WorkSource with IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for WorkSource with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkSource with @JavaLang.IsObject::{as_object}

///|
let f_work_source__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/WorkSource", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/WorkSource;>;
/// Docs: <https://developer.android.com/reference/android/os/WorkSource#CREATOR>
pub fn WorkSource::get_creator() -> Parcelable_Creator[@JniRuntime.JObject] {
  match f_work_source__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_work_source__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkSource", b"add", b"(Landroid/os/WorkSource;)Z", false,
)

///|
/// Merge the contents of other WorkSource in to this one.
/// Docs: <https://developer.android.com/reference/android/os/WorkSource#add(android.os.WorkSource)>
pub fn[T : IsWorkSource] WorkSource::add(self : WorkSource, other : T) -> Bool {
  let value = m_work_source__add.invoke_bool_obj(
    self.0,
    other.as_work_source().as_jobject(),
  )
  value
}

///|
let m_work_source__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkSource", b"clear", b"()V", false,
)

///|
/// Clear this WorkSource to be empty.
/// Docs: <https://developer.android.com/reference/android/os/WorkSource#clear()>
pub fn WorkSource::clear(self : WorkSource) -> Unit {
  m_work_source__clear.invoke_void_0(self.0)
}

///|
let m_work_source__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkSource", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/WorkSource#describeContents()>
pub fn WorkSource::describe_contents(self : WorkSource) -> Int32 {
  let value = m_work_source__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_work_source__diff : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkSource", b"diff", b"(Landroid/os/WorkSource;)Z", false,
)

///|
/// Compare this WorkSource with another.
/// Docs: <https://developer.android.com/reference/android/os/WorkSource#diff(android.os.WorkSource)>
pub fn[T : IsWorkSource] WorkSource::diff(self : WorkSource, other : T) -> Bool {
  let value = m_work_source__diff.invoke_bool_obj(
    self.0,
    other.as_work_source().as_jobject(),
  )
  value
}

///|
let m_work_source__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkSource", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/WorkSource#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WorkSource::equals(
  self : WorkSource,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_work_source__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_work_source__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkSource", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/WorkSource#hashCode()>
pub fn WorkSource::hash_code(self : WorkSource) -> Int32 {
  let value = m_work_source__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_work_source__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkSource", b"<init>", b"()V", false,
)

///|
/// Create an empty work source.
/// Docs: <https://developer.android.com/reference/android/os/WorkSource#WorkSource()>
pub fn WorkSource::new() -> WorkSource {
  let made = m_work_source__new.invoke_new_0()
  match made {
    Some(obj) => WorkSource::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkSource::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_source__new_work_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkSource", b"<init>", b"(Landroid/os/WorkSource;)V", false,
)

///|
/// Create a new WorkSource that is a copy of an existing one.
/// Docs: <https://developer.android.com/reference/android/os/WorkSource#WorkSource(android.os.WorkSource)>
pub fn[T : IsWorkSource] WorkSource::new_work_source(orig : T) -> WorkSource {
  let made = m_work_source__new_work_source.invoke_new_obj(
    orig.as_work_source().as_jobject(),
  )
  match made {
    Some(obj) => WorkSource::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkSource::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_source__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkSource", b"remove", b"(Landroid/os/WorkSource;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/WorkSource#remove(android.os.WorkSource)>
pub fn[T : IsWorkSource] WorkSource::remove(
  self : WorkSource,
  other : T,
) -> Bool {
  let value = m_work_source__remove.invoke_bool_obj(
    self.0,
    other.as_work_source().as_jobject(),
  )
  value
}

///|
let m_work_source__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkSource", b"set", b"(Landroid/os/WorkSource;)V", false,
)

///|
/// Replace the current contents of this work source with the given work source.
/// Docs: <https://developer.android.com/reference/android/os/WorkSource#set(android.os.WorkSource)>
pub fn[T : IsWorkSource] WorkSource::set(self : WorkSource, other : T) -> Unit {
  m_work_source__set.invoke_void_obj(
    self.0,
    other.as_work_source().as_jobject(),
  )
}

///|
let m_work_source__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkSource", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/WorkSource#toString()>
pub fn WorkSource::to_string_(self : WorkSource) -> String? {
  let value = m_work_source__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_work_source__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkSource", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/WorkSource#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] WorkSource::write_to_parcel(
  self : WorkSource,
  dest : T,
  flags : Int32,
) -> Unit {
  m_work_source__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WorkSource::cast(obj : T) -> WorkSource? {
  @JniRuntime.cast(obj.as_jobject())
}
