///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesCallback._Parcel>
/// java: androidx.wear.tiles.ResourcesCallback$_Parcel
pub struct ResourcesCallback__Parcel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourcesCallback__Parcel with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourcesCallback__Parcel with fn from_jobject(
  obj,
) {
  ResourcesCallback__Parcel(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourcesCallback__Parcel with fn static_class_name() {
  Some(b"androidx/wear/tiles/ResourcesCallback$_Parcel")
}

///|
pub impl Eq for ResourcesCallback__Parcel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourcesCallback__Parcel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourcesCallback__Parcel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourcesCallback__Parcel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourcesCallback__Parcel with Eq::{equal, not_equal}

///|
pub extend ResourcesCallback__Parcel with Hash::{hash_combine, hash}

///|
pub extend ResourcesCallback__Parcel with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourcesCallback__Parcel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourcesCallback__Parcel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourcesCallback__Parcel with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourcesCallback__Parcel {
  fn as_resources_callback_parcel(Self) -> ResourcesCallback__Parcel
}

///|
pub impl IsResourcesCallback__Parcel for ResourcesCallback__Parcel with fn as_resources_callback_parcel(
  self,
) {
  self
}

///|
pub extend ResourcesCallback__Parcel with IsResourcesCallback__Parcel::{
  as_resources_callback_parcel,
}

///|
pub impl @JavaLang.IsObject for ResourcesCallback__Parcel with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourcesCallback__Parcel with @JavaLang.IsObject::{as_object}

///|
let m_resources_callback_parcel__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourcesCallback$_Parcel", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesCallback._Parcel#_Parcel()>
pub fn ResourcesCallback__Parcel::new() -> ResourcesCallback__Parcel {
  let made = m_resources_callback_parcel__new.invoke_new_0()
  match made {
    Some(obj) => ResourcesCallback__Parcel::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResourcesCallback__Parcel::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourcesCallback__Parcel::cast(
  obj : T,
) -> ResourcesCallback__Parcel? {
  @JniRuntime.cast(obj.as_jobject())
}
