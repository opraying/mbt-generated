///|
/// Holder for parameters, used when a Tile update request is triggered.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileUpdateRequestData>
/// java: androidx.wear.tiles.TileUpdateRequestData
pub struct TileUpdateRequestData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileUpdateRequestData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileUpdateRequestData with fn from_jobject(
  obj,
) {
  TileUpdateRequestData(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileUpdateRequestData with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileUpdateRequestData")
}

///|
pub impl Eq for TileUpdateRequestData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileUpdateRequestData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileUpdateRequestData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileUpdateRequestData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileUpdateRequestData with Eq::{equal, not_equal}

///|
pub extend TileUpdateRequestData with Hash::{hash_combine, hash}

///|
pub extend TileUpdateRequestData with Show::{output, to_string}

///|
pub impl @debug.Debug for TileUpdateRequestData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TileUpdateRequestData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileUpdateRequestData with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileUpdateRequestData {
  fn as_tile_update_request_data(Self) -> TileUpdateRequestData
}

///|
pub impl IsTileUpdateRequestData for TileUpdateRequestData with fn as_tile_update_request_data(
  self,
) {
  self
}

///|
pub extend TileUpdateRequestData with IsTileUpdateRequestData::{
  as_tile_update_request_data,
}

///|
pub impl @AndroidOs.IsParcelable for TileUpdateRequestData with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend TileUpdateRequestData with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsProtoParcelable for TileUpdateRequestData with fn as_proto_parcelable(
  self,
) {
  ProtoParcelable::from_jobject(self.0)
}

///|
pub extend TileUpdateRequestData with IsProtoParcelable::{as_proto_parcelable}

///|
pub impl @JavaLang.IsObject for TileUpdateRequestData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileUpdateRequestData with @JavaLang.IsObject::{as_object}

///|
let f_tile_update_request_data__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/tiles/TileUpdateRequestData", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroidx/wear/tiles/TileUpdateRequestData;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileUpdateRequestData#CREATOR>
pub fn TileUpdateRequestData::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
]? {
  match f_tile_update_request_data__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileUpdateRequestData#VERSION_PLACEHOLDER>
pub const TileUpdateRequestData_VERSION_PLACEHOLDER : Int32 = 1

///|
let m_tile_update_request_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileUpdateRequestData", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileUpdateRequestData#TileUpdateRequestData()>
pub fn TileUpdateRequestData::new() -> TileUpdateRequestData {
  let made = m_tile_update_request_data__new.invoke_new_0()
  match made {
    Some(obj) => TileUpdateRequestData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TileUpdateRequestData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TileUpdateRequestData::cast(
  obj : T,
) -> TileUpdateRequestData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Get the payload contained within this ProtoParcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getContents()>
pub fn TileUpdateRequestData::contents(
  self : TileUpdateRequestData,
) -> @JniRuntime.JByteArray {
  self.as_proto_parcelable().contents()
}

///|
/// Gets the version of this Parcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getVersion()>
pub fn TileUpdateRequestData::version(self : TileUpdateRequestData) -> Int32 {
  self.as_proto_parcelable().version()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#describeContents()>
pub fn TileUpdateRequestData::describe_contents(
  self : TileUpdateRequestData,
) -> Int32 {
  self.as_proto_parcelable().describe_contents()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] TileUpdateRequestData::write_to_parcel(
  self : TileUpdateRequestData,
  dest : T,
  flags : Int32,
) -> Unit {
  self.as_proto_parcelable().write_to_parcel(dest, flags)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TileUpdateRequestData::equals(
  self : TileUpdateRequestData,
  o : T,
) -> Bool {
  self.as_proto_parcelable().equals(o)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#hashCode()>
pub fn TileUpdateRequestData::hash_code(self : TileUpdateRequestData) -> Int32 {
  self.as_proto_parcelable().hash_code()
}
