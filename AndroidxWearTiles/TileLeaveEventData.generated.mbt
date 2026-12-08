///|
/// Holder for Tiles' TileLeaveEvent class, to be parceled and transferred to a Tile Service.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileLeaveEventData>
/// java: androidx.wear.tiles.TileLeaveEventData
pub struct TileLeaveEventData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileLeaveEventData with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileLeaveEventData with fn from_jobject(obj) {
  TileLeaveEventData(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileLeaveEventData with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileLeaveEventData")
}

///|
pub impl Eq for TileLeaveEventData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileLeaveEventData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileLeaveEventData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileLeaveEventData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileLeaveEventData with Eq::{equal, not_equal}

///|
pub extend TileLeaveEventData with Hash::{hash_combine, hash}

///|
pub extend TileLeaveEventData with Show::{output, to_string}

///|
pub impl @debug.Debug for TileLeaveEventData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TileLeaveEventData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileLeaveEventData with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileLeaveEventData {
  fn as_tile_leave_event_data(Self) -> TileLeaveEventData
}

///|
pub impl IsTileLeaveEventData for TileLeaveEventData with fn as_tile_leave_event_data(
  self,
) {
  self
}

///|
pub extend TileLeaveEventData with IsTileLeaveEventData::{
  as_tile_leave_event_data,
}

///|
pub impl @AndroidOs.IsParcelable for TileLeaveEventData with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend TileLeaveEventData with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsProtoParcelable for TileLeaveEventData with fn as_proto_parcelable(
  self,
) {
  ProtoParcelable::from_jobject(self.0)
}

///|
pub extend TileLeaveEventData with IsProtoParcelable::{as_proto_parcelable}

///|
pub impl @JavaLang.IsObject for TileLeaveEventData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileLeaveEventData with @JavaLang.IsObject::{as_object}

///|
let f_tile_leave_event_data__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/tiles/TileLeaveEventData", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroidx/wear/tiles/TileLeaveEventData;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileLeaveEventData#CREATOR>
pub fn TileLeaveEventData::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
]? {
  match f_tile_leave_event_data__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileLeaveEventData#VERSION_PROTOBUF>
pub const TileLeaveEventData_VERSION_PROTOBUF : Int32 = 1

///|
let m_tile_leave_event_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileLeaveEventData", b"<init>", b"([BI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileLeaveEventData#TileLeaveEventData(byte[],%20int)>
pub fn TileLeaveEventData::new(
  params : @JniRuntime.JByteArray,
  version : Int32,
) -> TileLeaveEventData {
  let args = m_tile_leave_event_data__new.borrow_args(2)
  let held0 = params.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, version)
  let made = m_tile_leave_event_data__new.invoke_new(args)
  m_tile_leave_event_data__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => TileLeaveEventData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TileLeaveEventData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TileLeaveEventData::cast(
  obj : T,
) -> TileLeaveEventData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Get the payload contained within this ProtoParcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getContents()>
pub fn TileLeaveEventData::contents(
  self : TileLeaveEventData,
) -> @JniRuntime.JByteArray {
  self.as_proto_parcelable().contents()
}

///|
/// Gets the version of this Parcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getVersion()>
pub fn TileLeaveEventData::version(self : TileLeaveEventData) -> Int32 {
  self.as_proto_parcelable().version()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#describeContents()>
pub fn TileLeaveEventData::describe_contents(
  self : TileLeaveEventData,
) -> Int32 {
  self.as_proto_parcelable().describe_contents()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] TileLeaveEventData::write_to_parcel(
  self : TileLeaveEventData,
  dest : T,
  flags : Int32,
) -> Unit {
  self.as_proto_parcelable().write_to_parcel(dest, flags)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TileLeaveEventData::equals(
  self : TileLeaveEventData,
  o : T,
) -> Bool {
  self.as_proto_parcelable().equals(o)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#hashCode()>
pub fn TileLeaveEventData::hash_code(self : TileLeaveEventData) -> Int32 {
  self.as_proto_parcelable().hash_code()
}
