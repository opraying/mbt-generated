///|
/// Holder for Tiles' TileRemoveEvent class, to be parceled and transferred to a Tile Service.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileRemoveEventData>
/// java: androidx.wear.tiles.TileRemoveEventData
pub struct TileRemoveEventData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileRemoveEventData with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileRemoveEventData with fn from_jobject(
  obj,
) {
  TileRemoveEventData(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileRemoveEventData with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileRemoveEventData")
}

///|
pub impl Eq for TileRemoveEventData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileRemoveEventData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileRemoveEventData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileRemoveEventData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileRemoveEventData with Eq::{equal, not_equal}

///|
pub extend TileRemoveEventData with Hash::{hash_combine, hash}

///|
pub extend TileRemoveEventData with Show::{output, to_string}

///|
pub impl @debug.Debug for TileRemoveEventData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TileRemoveEventData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileRemoveEventData with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileRemoveEventData {
  fn as_tile_remove_event_data(Self) -> TileRemoveEventData
}

///|
pub impl IsTileRemoveEventData for TileRemoveEventData with fn as_tile_remove_event_data(
  self,
) {
  self
}

///|
pub extend TileRemoveEventData with IsTileRemoveEventData::{
  as_tile_remove_event_data,
}

///|
pub impl @AndroidOs.IsParcelable for TileRemoveEventData with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend TileRemoveEventData with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsProtoParcelable for TileRemoveEventData with fn as_proto_parcelable(
  self,
) {
  ProtoParcelable::from_jobject(self.0)
}

///|
pub extend TileRemoveEventData with IsProtoParcelable::{as_proto_parcelable}

///|
pub impl @JavaLang.IsObject for TileRemoveEventData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileRemoveEventData with @JavaLang.IsObject::{as_object}

///|
let f_tile_remove_event_data__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/tiles/TileRemoveEventData", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroidx/wear/tiles/TileRemoveEventData;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileRemoveEventData#CREATOR>
pub fn TileRemoveEventData::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
]? {
  match f_tile_remove_event_data__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileRemoveEventData#VERSION_PROTOBUF>
pub const TileRemoveEventData_VERSION_PROTOBUF : Int32 = 1

///|
let m_tile_remove_event_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileRemoveEventData", b"<init>", b"([BI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileRemoveEventData#TileRemoveEventData(byte[],%20int)>
pub fn TileRemoveEventData::new(
  params : @JniRuntime.JByteArray,
  version : Int32,
) -> TileRemoveEventData {
  let args = m_tile_remove_event_data__new.borrow_args(2)
  let held0 = params.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, version)
  let made = m_tile_remove_event_data__new.invoke_new(args)
  m_tile_remove_event_data__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => TileRemoveEventData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TileRemoveEventData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TileRemoveEventData::cast(
  obj : T,
) -> TileRemoveEventData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Get the payload contained within this ProtoParcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getContents()>
pub fn TileRemoveEventData::contents(
  self : TileRemoveEventData,
) -> @JniRuntime.JByteArray {
  self.as_proto_parcelable().contents()
}

///|
/// Gets the version of this Parcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getVersion()>
pub fn TileRemoveEventData::version(self : TileRemoveEventData) -> Int32 {
  self.as_proto_parcelable().version()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#describeContents()>
pub fn TileRemoveEventData::describe_contents(
  self : TileRemoveEventData,
) -> Int32 {
  self.as_proto_parcelable().describe_contents()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] TileRemoveEventData::write_to_parcel(
  self : TileRemoveEventData,
  dest : T,
  flags : Int32,
) -> Unit {
  self.as_proto_parcelable().write_to_parcel(dest, flags)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TileRemoveEventData::equals(
  self : TileRemoveEventData,
  o : T,
) -> Bool {
  self.as_proto_parcelable().equals(o)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#hashCode()>
pub fn TileRemoveEventData::hash_code(self : TileRemoveEventData) -> Int32 {
  self.as_proto_parcelable().hash_code()
}
