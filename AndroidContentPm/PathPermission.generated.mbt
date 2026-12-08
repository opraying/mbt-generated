///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PathPermission>
/// java: android.content.pm.PathPermission
pub struct PathPermission(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PathPermission with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PathPermission with fn from_jobject(obj) {
  PathPermission(obj)
}

///|
pub impl @JniRuntime.JavaObject for PathPermission with fn static_class_name() {
  Some(b"android/content/pm/PathPermission")
}

///|
pub impl Eq for PathPermission with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PathPermission with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PathPermission with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PathPermission with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PathPermission with Eq::{equal, not_equal}

///|
pub extend PathPermission with Hash::{hash_combine, hash}

///|
pub extend PathPermission with Show::{output, to_string}

///|
pub impl @debug.Debug for PathPermission with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PathPermission",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PathPermission with @debug.Debug::{to_repr}

///|
pub(open) trait IsPathPermission {
  fn as_path_permission(Self) -> PathPermission
}

///|
pub impl IsPathPermission for PathPermission with fn as_path_permission(self) {
  self
}

///|
pub extend PathPermission with IsPathPermission::{as_path_permission}

///|
pub impl @AndroidOs.IsParcelable for PathPermission with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PathPermission with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidOs.IsPatternMatcher for PathPermission with fn as_pattern_matcher(
  self,
) {
  @AndroidOs.PatternMatcher::from_jobject(self.0)
}

///|
pub extend PathPermission with @AndroidOs.IsPatternMatcher::{as_pattern_matcher}

///|
pub impl @JavaLang.IsObject for PathPermission with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PathPermission with @JavaLang.IsObject::{as_object}

///|
let f_path_permission__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PathPermission", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/PathPermission;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PathPermission#CREATOR>
pub fn PathPermission::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_path_permission__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_path_permission__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PathPermission", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PathPermission#PathPermission(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] PathPermission::new(src : T) -> PathPermission {
  let made = m_path_permission__new.invoke_new_obj(src.as_parcel().as_jobject())
  match made {
    Some(obj) => PathPermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PathPermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_path_permission__new_string_int_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PathPermission", b"<init>", b"(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PathPermission#PathPermission(java.lang.String,%20int,%20java.lang.String,%20java.lang.String)>
pub fn PathPermission::new_string_int_string_string(
  pattern : String,
  type_ : Int32,
  read_permission : String,
  write_permission : String,
) -> PathPermission {
  let args = m_path_permission__new_string_int_string_string.borrow_args(4)
  args.set_string(0, pattern)
  args.set_i32(1, type_)
  args.set_string(2, read_permission)
  args.set_string(3, write_permission)
  let made = m_path_permission__new_string_int_string_string.invoke_new(args)
  args.drop_locals()
  m_path_permission__new_string_int_string_string.release_args()
  match made {
    Some(obj) => PathPermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PathPermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_path_permission__read_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PathPermission", b"getReadPermission", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PathPermission#getReadPermission()>
pub fn PathPermission::read_permission(self : PathPermission) -> String? {
  let value = m_path_permission__read_permission.invoke_string_0(self.0)
  value
}

///|
let m_path_permission__write_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PathPermission", b"getWritePermission", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PathPermission#getWritePermission()>
pub fn PathPermission::write_permission(self : PathPermission) -> String? {
  let value = m_path_permission__write_permission.invoke_string_0(self.0)
  value
}

///|
let m_path_permission__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PathPermission", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PathPermission#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PathPermission::write_to_parcel(
  self : PathPermission,
  dest : T,
  flags : Int32,
) -> Unit {
  m_path_permission__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PathPermission::cast(
  obj : T,
) -> PathPermission? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher#getPath()>
pub fn PathPermission::path(self : PathPermission) -> String? {
  self.as_pattern_matcher().path()
}

///|
/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher#getType()>
pub fn PathPermission::get_type(self : PathPermission) -> Int32 {
  self.as_pattern_matcher().get_type()
}

///|
/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher#match(java.lang.String)>
pub fn PathPermission::match_(self : PathPermission, str : String) -> Bool {
  self.as_pattern_matcher().match_(str)
}

///|
/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher#toString()>
pub fn PathPermission::to_string_(self : PathPermission) -> String? {
  self.as_pattern_matcher().to_string_()
}

///|
/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher#describeContents()>
pub fn PathPermission::describe_contents(self : PathPermission) -> Int32 {
  self.as_pattern_matcher().describe_contents()
}
