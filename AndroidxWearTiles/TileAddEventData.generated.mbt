///|
/// Holder for Tiles' TileAddEvent class, to be parceled and transferred to a Tile Service.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileAddEventData>
/// java: androidx.wear.tiles.TileAddEventData
pub struct TileAddEventData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileAddEventData with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileAddEventData with fn from_jobject(obj) {
  TileAddEventData(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileAddEventData with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileAddEventData")
}

///|
pub impl Eq for TileAddEventData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileAddEventData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileAddEventData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileAddEventData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileAddEventData with Eq::{equal, not_equal}

///|
pub extend TileAddEventData with Hash::{hash_combine, hash}

///|
pub extend TileAddEventData with Show::{output, to_string}

///|
pub impl @debug.Debug for TileAddEventData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TileAddEventData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileAddEventData with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileAddEventData {
  fn as_tile_add_event_data(Self) -> TileAddEventData
}

///|
pub impl IsTileAddEventData for TileAddEventData with fn as_tile_add_event_data(
  self,
) {
  self
}

///|
pub extend TileAddEventData with IsTileAddEventData::{as_tile_add_event_data}

///|
pub impl @AndroidOs.IsParcelable for TileAddEventData with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend TileAddEventData with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsProtoParcelable for TileAddEventData with fn as_proto_parcelable(
  self,
) {
  ProtoParcelable::from_jobject(self.0)
}

///|
pub extend TileAddEventData with IsProtoParcelable::{as_proto_parcelable}

///|
pub impl @JavaLang.IsObject for TileAddEventData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileAddEventData with @JavaLang.IsObject::{as_object}

///|
let f_tile_add_event_data__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/tiles/TileAddEventData", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroidx/wear/tiles/TileAddEventData;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileAddEventData#CREATOR>
pub fn TileAddEventData::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
]? {
  match f_tile_add_event_data__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileAddEventData#VERSION_PROTOBUF>
pub const TileAddEventData_VERSION_PROTOBUF : Int32 = 1

///|
let m_tile_add_event_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileAddEventData", b"<init>", b"([BI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileAddEventData#TileAddEventData(byte[],%20int)>
pub fn TileAddEventData::new(
  params : @JniRuntime.JByteArray,
  version : Int32,
) -> TileAddEventData {
  let args = m_tile_add_event_data__new.borrow_args(2)
  let held0 = params.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, version)
  let made = m_tile_add_event_data__new.invoke_new(args)
  m_tile_add_event_data__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => TileAddEventData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TileAddEventData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TileAddEventData::cast(
  obj : T,
) -> TileAddEventData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Get the payload contained within this ProtoParcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getContents()>
pub fn TileAddEventData::contents(
  self : TileAddEventData,
) -> @JniRuntime.JByteArray {
  self.as_proto_parcelable().contents()
}

///|
/// Gets the version of this Parcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getVersion()>
pub fn TileAddEventData::version(self : TileAddEventData) -> Int32 {
  self.as_proto_parcelable().version()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#describeContents()>
pub fn TileAddEventData::describe_contents(self : TileAddEventData) -> Int32 {
  self.as_proto_parcelable().describe_contents()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] TileAddEventData::write_to_parcel(
  self : TileAddEventData,
  dest : T,
  flags : Int32,
) -> Unit {
  self.as_proto_parcelable().write_to_parcel(dest, flags)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TileAddEventData::equals(
  self : TileAddEventData,
  o : T,
) -> Bool {
  self.as_proto_parcelable().equals(o)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#hashCode()>
pub fn TileAddEventData::hash_code(self : TileAddEventData) -> Int32 {
  self.as_proto_parcelable().hash_code()
}
