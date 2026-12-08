///|
/// Identifier for a specific application component (`android.app.Activity`, `android.app.Service`, `android.content.BroadcastReceiver`, or `android.content.ContentProvider`) that is available.
/// signature: Ljava/lang/Object;Landroid/os/Parcelable;Ljava/lang/Cloneable;Ljava/lang/Comparable<Landroid/content/ComponentName;>;
/// Docs: <https://developer.android.com/reference/android/content/ComponentName>
/// java: android.content.ComponentName
pub struct ComponentName(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComponentName with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComponentName with fn from_jobject(obj) {
  ComponentName(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComponentName with fn static_class_name() {
  Some(b"android/content/ComponentName")
}

///|
pub impl Eq for ComponentName with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComponentName with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComponentName with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComponentName with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComponentName with Eq::{equal, not_equal}

///|
pub extend ComponentName with Hash::{hash_combine, hash}

///|
pub extend ComponentName with Show::{output, to_string}

///|
pub impl @debug.Debug for ComponentName with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComponentName",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComponentName with @debug.Debug::{to_repr}

///|
pub(open) trait IsComponentName {
  fn as_component_name(Self) -> ComponentName
}

///|
pub impl IsComponentName for ComponentName with fn as_component_name(self) {
  self
}

///|
pub extend ComponentName with IsComponentName::{as_component_name}

///|
pub impl @AndroidOs.IsParcelable for ComponentName with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ComponentName with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsCloneable for ComponentName with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend ComponentName with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsComparable for ComponentName with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ComponentName with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for ComponentName with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComponentName with @JavaLang.IsObject::{as_object}

///|
let f_component_name__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/ComponentName", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/ComponentName;>;
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#CREATOR>
pub fn ComponentName::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_component_name__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_component_name__class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"getClassName", b"()Ljava/lang/String;", false,
)

///|
/// Return the class name of this component.
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#getClassName()>
pub fn ComponentName::class_name(self : ComponentName) -> String {
  let value = m_component_name__class_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_component_name__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"clone", b"()Landroid/content/ComponentName;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#clone()>
pub fn ComponentName::clone(self : ComponentName) -> ComponentName? {
  let value = m_component_name__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ComponentName::from_jobject(obj))
  }
}

///|
let m_component_name__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"compareTo", b"(Landroid/content/ComponentName;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#compareTo(android.content.ComponentName)>
pub fn[T : IsComponentName] ComponentName::compare_to(
  self : ComponentName,
  that : T,
) -> Int32 {
  let value = m_component_name__compare_to.invoke_i32_obj(
    self.0,
    that.as_component_name().as_jobject(),
  )
  value
}

///|
let m_component_name__create_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"createRelative", b"(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ComponentName;",
  true,
)

///|
/// Create a new component identifier where the class name may be specified as either absolute or relative to the containing package.
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#createRelative(android.content.Context,%20java.lang.String)>
pub fn[T : IsContext] ComponentName::create_relative(
  pkg : T,
  cls : String,
) -> ComponentName {
  let args = m_component_name__create_relative.borrow_args(2)
  let held0 = pkg.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, cls)
  let value = m_component_name__create_relative.invoke_static_obj(args)
  args.drop_locals()
  m_component_name__create_relative.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ComponentName::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComponentName::from_jobject(obj)
  }
}

///|
let m_component_name__create_relative_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"createRelative", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/content/ComponentName;",
  true,
)

///|
/// Create a new component identifier where the class name may be specified as either absolute or relative to the containing package.
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#createRelative(java.lang.String,%20java.lang.String)>
pub fn ComponentName::create_relative_string_string(
  pkg : String,
  cls : String,
) -> ComponentName {
  let args = m_component_name__create_relative_string_string.borrow_args(2)
  args.set_string(0, pkg)
  args.set_string(1, cls)
  let value = m_component_name__create_relative_string_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_component_name__create_relative_string_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ComponentName::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComponentName::from_jobject(obj)
  }
}

///|
let m_component_name__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#describeContents()>
pub fn ComponentName::describe_contents(self : ComponentName) -> Int32 {
  let value = m_component_name__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_component_name__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Two components are considered to be equal if the packages in which they reside have the same name, and if the classes that implement each component also have the same name.
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ComponentName::equals(
  self : ComponentName,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_component_name__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_component_name__flatten_to_short_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"flattenToShortString", b"()Ljava/lang/String;",
  false,
)

///|
/// The same as `#flattenToString()`, but abbreviates the class name if it is a suffix of the package.
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#flattenToShortString()>
pub fn ComponentName::flatten_to_short_string(self : ComponentName) -> String {
  let value = m_component_name__flatten_to_short_string.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_component_name__flatten_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"flattenToString", b"()Ljava/lang/String;",
  false,
)

///|
/// Return a String that unambiguously describes both the package and class names contained in the ComponentName.
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#flattenToString()>
pub fn ComponentName::flatten_to_string(self : ComponentName) -> String {
  let value = m_component_name__flatten_to_string.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_component_name__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#hashCode()>
pub fn ComponentName::hash_code(self : ComponentName) -> Int32 {
  let value = m_component_name__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_component_name__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Instantiate a new ComponentName from the data in a Parcel that was previously written with `#writeToParcel(Parcel, int)`.
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#ComponentName(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ComponentName::new(in_ : T) -> ComponentName {
  let made = m_component_name__new.invoke_new_obj(in_.as_parcel().as_jobject())
  match made {
    Some(obj) => ComponentName::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComponentName::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_component_name__new_context_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"<init>", b"(Landroid/content/Context;Ljava/lang/Class;)V",
  false,
)

///|
/// Create a new component identifier from a Context and Class object.
/// signature: (Landroid/content/Context;Ljava/lang/Class<*>;)V
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#ComponentName(android.content.Context,%20java.lang.Class)>
pub fn[T0 : IsContext, T1 : @JavaLang.IsClass] ComponentName::new_context_class(
  pkg : T0,
  cls : T1,
) -> ComponentName {
  let args = m_component_name__new_context_class.borrow_args(2)
  let held0 = pkg.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = cls.as_class().as_jobject()
  args.set_obj(1, held1)
  let made = m_component_name__new_context_class.invoke_new(args)
  m_component_name__new_context_class.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ComponentName::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComponentName::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_component_name__new_context_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"<init>", b"(Landroid/content/Context;Ljava/lang/String;)V",
  false,
)

///|
/// Create a new component identifier from a Context and class name.
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#ComponentName(android.content.Context,%20java.lang.String)>
pub fn[T : IsContext] ComponentName::new_context_string(
  pkg : T,
  cls : String,
) -> ComponentName {
  let args = m_component_name__new_context_string.borrow_args(2)
  let held0 = pkg.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, cls)
  let made = m_component_name__new_context_string.invoke_new(args)
  args.drop_locals()
  m_component_name__new_context_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ComponentName::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComponentName::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_component_name__new_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Create a new component identifier.
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#ComponentName(java.lang.String,%20java.lang.String)>
pub fn ComponentName::new_string_string(
  pkg : String,
  cls : String,
) -> ComponentName {
  let args = m_component_name__new_string_string.borrow_args(2)
  args.set_string(0, pkg)
  args.set_string(1, cls)
  let made = m_component_name__new_string_string.invoke_new(args)
  args.drop_locals()
  m_component_name__new_string_string.release_args()
  match made {
    Some(obj) => ComponentName::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComponentName::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_component_name__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"getPackageName", b"()Ljava/lang/String;", false,
)

///|
/// Return the package name of this component.
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#getPackageName()>
pub fn ComponentName::package_name(self : ComponentName) -> String {
  let value = m_component_name__package_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_component_name__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"readFromParcel", b"(Landroid/os/Parcel;)Landroid/content/ComponentName;",
  true,
)

///|
/// Read a ComponentName from a Parcel that was previously written with `#writeToParcel(ComponentName, Parcel)`, returning either a null or new object as appropriate.
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#readFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ComponentName::read_from_parcel(
  in_ : T,
) -> ComponentName? {
  let value = m_component_name__read_from_parcel.invoke_static_obj_obj(
    in_.as_parcel().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ComponentName::from_jobject(obj))
  }
}

///|
let m_component_name__short_class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"getShortClassName", b"()Ljava/lang/String;",
  false,
)

///|
/// Return the class name, either fully qualified or in a shortened form (with a leading '.') if it is a suffix of the package.
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#getShortClassName()>
pub fn ComponentName::short_class_name(self : ComponentName) -> String? {
  let value = m_component_name__short_class_name.invoke_string_0(self.0)
  value
}

///|
let m_component_name__to_short_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"toShortString", b"()Ljava/lang/String;", false,
)

///|
/// Return string representation of this class without the class's name as a prefix.
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#toShortString()>
pub fn ComponentName::to_short_string(self : ComponentName) -> String? {
  let value = m_component_name__to_short_string.invoke_string_0(self.0)
  value
}

///|
let m_component_name__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#toString()>
pub fn ComponentName::to_string_(self : ComponentName) -> String? {
  let value = m_component_name__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_component_name__unflatten_from_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"unflattenFromString", b"(Ljava/lang/String;)Landroid/content/ComponentName;",
  true,
)

///|
/// Recover a ComponentName from a String that was previously created with `#flattenToString()`.
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#unflattenFromString(java.lang.String)>
pub fn ComponentName::unflatten_from_string(str : String) -> ComponentName? {
  let args = m_component_name__unflatten_from_string.borrow_args(1)
  args.set_string(0, str)
  let value = m_component_name__unflatten_from_string.invoke_static_obj(args)
  args.drop_locals()
  m_component_name__unflatten_from_string.release_args()
  match value {
    None => None
    Some(obj) => Some(ComponentName::from_jobject(obj))
  }
}

///|
let m_component_name__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"writeToParcel", b"(Landroid/content/ComponentName;Landroid/os/Parcel;)V",
  true,
)

///|
/// Write a ComponentName to a Parcel, handling null pointers.
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#writeToParcel(android.content.ComponentName,%20android.os.Parcel)>
pub fn[T0 : IsComponentName, T1 : @AndroidOs.IsParcel] ComponentName::write_to_parcel(
  c : T0,
  out : T1,
) -> Unit {
  let args = m_component_name__write_to_parcel.borrow_args(2)
  let held0 = c.as_component_name().as_jobject()
  args.set_obj(0, held0)
  let held1 = out.as_parcel().as_jobject()
  args.set_obj(1, held1)
  m_component_name__write_to_parcel.invoke_static_void(args)
  m_component_name__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_component_name__write_to_parcel_parcel_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentName", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ComponentName#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ComponentName::write_to_parcel_parcel_int(
  self : ComponentName,
  out : T,
  flags : Int32,
) -> Unit {
  m_component_name__write_to_parcel_parcel_int.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ComponentName::cast(
  obj : T,
) -> ComponentName? {
  @JniRuntime.cast(obj.as_jobject())
}
