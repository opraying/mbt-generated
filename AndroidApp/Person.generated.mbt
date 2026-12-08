///|
/// Provides an immutable reference to an entity that appears repeatedly on different surfaces of the platform.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Person>
/// java: android.app.Person
pub struct Person(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Person with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Person with fn from_jobject(obj) {
  Person(obj)
}

///|
pub impl @JniRuntime.JavaObject for Person with fn static_class_name() {
  Some(b"android/app/Person")
}

///|
pub impl Eq for Person with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Person with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Person with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Person with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Person with Eq::{equal, not_equal}

///|
pub extend Person with Hash::{hash_combine, hash}

///|
pub extend Person with Show::{output, to_string}

///|
pub impl @debug.Debug for Person with fn to_repr(self) {
  @debug.Repr::opaque_("Person", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Person with @debug.Debug::{to_repr}

///|
pub(open) trait IsPerson {
  fn as_person(Self) -> Person
}

///|
pub impl IsPerson for Person with fn as_person(self) {
  self
}

///|
pub extend Person with IsPerson::{as_person}

///|
pub impl @AndroidOs.IsParcelable for Person with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Person with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Person with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Person with @JavaLang.IsObject::{as_object}

///|
let f_person__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Person", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/Person;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Person#CREATOR>
pub fn Person::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_person__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn Person::creator_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_person__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Person", b"describeContents", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Person#describeContents()>
pub fn Person::describe_contents(
  self : Person,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_person__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn Person::describe_contents_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_person__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Person", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Person#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Person::equals(
  self : Person,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_person__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn Person::equals_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_person__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Person", b"hashCode", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Person#hashCode()>
pub fn Person::hash_code(self : Person) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_person__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn Person::hash_code_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_person__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Person", b"getIcon", b"()Landroid/graphics/drawable/Icon;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Person#getIcon()>
pub fn Person::icon(
  self : Person,
) -> @AndroidGraphicsDrawable.Icon? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_person__icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Icon::from_jobject(obj))
  }
}

///|
pub fn Person::icon_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_person__is_bot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Person", b"isBot", b"()Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Person#isBot()>
pub fn Person::is_bot(self : Person) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_person__is_bot.invoke_bool_0(self.0)
  value
}

///|
pub fn Person::is_bot_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_person__is_important : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Person", b"isImportant", b"()Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Person#isImportant()>
pub fn Person::is_important(self : Person) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_person__is_important.invoke_bool_0(self.0)
  value
}

///|
pub fn Person::is_important_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_person__key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Person", b"getKey", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Person#getKey()>
pub fn Person::key(self : Person) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_person__key.invoke_string_0(self.0)
  value
}

///|
pub fn Person::key_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_person__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Person", b"getName", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Person#getName()>
pub fn Person::name(
  self : Person,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_person__name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn Person::name_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_person__to_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Person", b"toBuilder", b"()Landroid/app/Person$Builder;", false,
)

///|
/// Creates and returns a new `Builder` initialized with this Person's data.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Person#toBuilder()>
pub fn Person::to_builder(
  self : Person,
) -> Person_Builder? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_person__to_builder.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Person_Builder::from_jobject(obj))
  }
}

///|
pub fn Person::to_builder_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_person__uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Person", b"getUri", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Person#getUri()>
pub fn Person::uri(self : Person) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_person__uri.invoke_string_0(self.0)
  value
}

///|
pub fn Person::uri_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_person__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Person", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Person#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Person::write_to_parcel(
  self : Person,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_person__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn Person::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] Person::cast(obj : T) -> Person? {
  @JniRuntime.cast(obj.as_jobject())
}
