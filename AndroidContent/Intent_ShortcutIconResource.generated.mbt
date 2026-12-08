///|
/// Represents a shortcut/live folder icon resource.
/// Docs: <https://developer.android.com/reference/android/content/Intent.ShortcutIconResource>
/// java: android.content.Intent$ShortcutIconResource
pub struct Intent_ShortcutIconResource(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Intent_ShortcutIconResource with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Intent_ShortcutIconResource with fn from_jobject(
  obj,
) {
  Intent_ShortcutIconResource(obj)
}

///|
pub impl @JniRuntime.JavaObject for Intent_ShortcutIconResource with fn static_class_name() {
  Some(b"android/content/Intent$ShortcutIconResource")
}

///|
pub impl Eq for Intent_ShortcutIconResource with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Intent_ShortcutIconResource with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Intent_ShortcutIconResource with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Intent_ShortcutIconResource with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Intent_ShortcutIconResource with Eq::{equal, not_equal}

///|
pub extend Intent_ShortcutIconResource with Hash::{hash_combine, hash}

///|
pub extend Intent_ShortcutIconResource with Show::{output, to_string}

///|
pub impl @debug.Debug for Intent_ShortcutIconResource with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Intent_ShortcutIconResource",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Intent_ShortcutIconResource with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntent_ShortcutIconResource {
  fn as_intent_shortcut_icon_resource(Self) -> Intent_ShortcutIconResource
}

///|
pub impl IsIntent_ShortcutIconResource for Intent_ShortcutIconResource with fn as_intent_shortcut_icon_resource(
  self,
) {
  self
}

///|
pub extend Intent_ShortcutIconResource with IsIntent_ShortcutIconResource::{
  as_intent_shortcut_icon_resource,
}

///|
pub impl @AndroidOs.IsParcelable for Intent_ShortcutIconResource with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Intent_ShortcutIconResource with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for Intent_ShortcutIconResource with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Intent_ShortcutIconResource with @JavaLang.IsObject::{as_object}

///|
let f_intent_shortcut_icon_resource__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/Intent$ShortcutIconResource", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/Intent$ShortcutIconResource;>;
/// Docs: <https://developer.android.com/reference/android/content/Intent.ShortcutIconResource#CREATOR>
pub fn Intent_ShortcutIconResource::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_intent_shortcut_icon_resource__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_intent_shortcut_icon_resource__package_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/Intent$ShortcutIconResource", b"packageName", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent.ShortcutIconResource#packageName>
pub fn Intent_ShortcutIconResource::get_package_name(
  self : Intent_ShortcutIconResource,
) -> String? {
  match f_intent_shortcut_icon_resource__package_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn Intent_ShortcutIconResource::set_package_name(
  self : Intent_ShortcutIconResource,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_intent_shortcut_icon_resource__package_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_intent_shortcut_icon_resource__resource_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/Intent$ShortcutIconResource", b"resourceName", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent.ShortcutIconResource#resourceName>
pub fn Intent_ShortcutIconResource::get_resource_name(
  self : Intent_ShortcutIconResource,
) -> String? {
  match f_intent_shortcut_icon_resource__resource_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn Intent_ShortcutIconResource::set_resource_name(
  self : Intent_ShortcutIconResource,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_intent_shortcut_icon_resource__resource_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_intent_shortcut_icon_resource__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent$ShortcutIconResource", b"describeContents", b"()I", false,
)

///|
/// No special parcel contents.
/// Docs: <https://developer.android.com/reference/android/content/Intent.ShortcutIconResource#describeContents()>
pub fn Intent_ShortcutIconResource::describe_contents(
  self : Intent_ShortcutIconResource,
) -> Int32 {
  let value = m_intent_shortcut_icon_resource__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_intent_shortcut_icon_resource__from_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent$ShortcutIconResource", b"fromContext", b"(Landroid/content/Context;I)Landroid/content/Intent$ShortcutIconResource;",
  true,
)

///|
/// Creates a new ShortcutIconResource for the specified context and resource identifier.
/// Docs: <https://developer.android.com/reference/android/content/Intent.ShortcutIconResource#fromContext(android.content.Context,%20int)>
pub fn[T : IsContext] Intent_ShortcutIconResource::from_context(
  context : T,
  resource_id : Int32,
) -> Intent_ShortcutIconResource? {
  let args = m_intent_shortcut_icon_resource__from_context.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resource_id)
  let value = m_intent_shortcut_icon_resource__from_context.invoke_static_obj(
    args,
  )
  m_intent_shortcut_icon_resource__from_context.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Intent_ShortcutIconResource::from_jobject(obj))
  }
}

///|
let m_intent_shortcut_icon_resource__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent$ShortcutIconResource", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent.ShortcutIconResource#ShortcutIconResource()>
pub fn Intent_ShortcutIconResource::new() -> Intent_ShortcutIconResource {
  let made = m_intent_shortcut_icon_resource__new.invoke_new_0()
  match made {
    Some(obj) => Intent_ShortcutIconResource::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Intent_ShortcutIconResource::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_intent_shortcut_icon_resource__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent$ShortcutIconResource", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent.ShortcutIconResource#toString()>
pub fn Intent_ShortcutIconResource::to_string_(
  self : Intent_ShortcutIconResource,
) -> String? {
  let value = m_intent_shortcut_icon_resource__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_intent_shortcut_icon_resource__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent$ShortcutIconResource", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent.ShortcutIconResource#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Intent_ShortcutIconResource::write_to_parcel(
  self : Intent_ShortcutIconResource,
  dest : T,
  flags : Int32,
) -> Unit {
  m_intent_shortcut_icon_resource__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Intent_ShortcutIconResource::cast(
  obj : T,
) -> Intent_ShortcutIconResource? {
  @JniRuntime.cast(obj.as_jobject())
}
