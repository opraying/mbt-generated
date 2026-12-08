///|
/// signature: Ljava/lang/Enum<Landroidx/wear/watchface/style/WatchFaceLayer;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/WatchFaceLayer>
/// java: androidx.wear.watchface.style.WatchFaceLayer
pub struct WatchFaceLayer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceLayer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceLayer with fn from_jobject(obj) {
  WatchFaceLayer(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceLayer with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/WatchFaceLayer")
}

///|
pub impl Eq for WatchFaceLayer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceLayer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceLayer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceLayer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceLayer with Eq::{equal, not_equal}

///|
pub extend WatchFaceLayer with Hash::{hash_combine, hash}

///|
pub extend WatchFaceLayer with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceLayer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFaceLayer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceLayer with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceLayer {
  fn as_watch_face_layer(Self) -> WatchFaceLayer
}

///|
pub impl IsWatchFaceLayer for WatchFaceLayer with fn as_watch_face_layer(self) {
  self
}

///|
pub extend WatchFaceLayer with IsWatchFaceLayer::{as_watch_face_layer}

///|
pub impl @JavaIo.IsSerializable for WatchFaceLayer with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend WatchFaceLayer with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for WatchFaceLayer with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend WatchFaceLayer with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for WatchFaceLayer with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend WatchFaceLayer with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for WatchFaceLayer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceLayer with @JavaLang.IsObject::{as_object}

///|
let f_watch_face_layer__all_watch_face_layers : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/WatchFaceLayer", b"ALL_WATCH_FACE_LAYERS", b"Ljava/util/Set;",
  true,
)

///|
/// signature: Ljava/util/Set<Landroidx/wear/watchface/style/WatchFaceLayer;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/WatchFaceLayer#ALL_WATCH_FACE_LAYERS>
pub fn WatchFaceLayer::get_all_watch_face_layers() -> @JavaUtil.Set[
  @JniRuntime.JObject,
] {
  match f_watch_face_layer__all_watch_face_layers.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
let f_watch_face_layer__base : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/WatchFaceLayer", b"BASE", b"Landroidx/wear/watchface/style/WatchFaceLayer;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/WatchFaceLayer#BASE>
pub fn WatchFaceLayer::get_base() -> WatchFaceLayer {
  match f_watch_face_layer__base.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WatchFaceLayer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WatchFaceLayer::from_jobject(obj)
  }
}

///|
let f_watch_face_layer__complications : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/WatchFaceLayer", b"COMPLICATIONS", b"Landroidx/wear/watchface/style/WatchFaceLayer;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/WatchFaceLayer#COMPLICATIONS>
pub fn WatchFaceLayer::get_complications() -> WatchFaceLayer {
  match f_watch_face_layer__complications.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WatchFaceLayer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WatchFaceLayer::from_jobject(obj)
  }
}

///|
let f_watch_face_layer__complications_overlay : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/WatchFaceLayer", b"COMPLICATIONS_OVERLAY", b"Landroidx/wear/watchface/style/WatchFaceLayer;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/WatchFaceLayer#COMPLICATIONS_OVERLAY>
pub fn WatchFaceLayer::get_complications_overlay() -> WatchFaceLayer {
  match f_watch_face_layer__complications_overlay.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WatchFaceLayer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WatchFaceLayer::from_jobject(obj)
  }
}

///|
let f_watch_face_layer__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/WatchFaceLayer", b"Companion", b"Landroidx/wear/watchface/style/WatchFaceLayer$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/WatchFaceLayer#Companion>
pub fn WatchFaceLayer::get_companion() -> WatchFaceLayer_Companion {
  match f_watch_face_layer__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WatchFaceLayer_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WatchFaceLayer_Companion::from_jobject(obj)
  }
}

///|
let m_watch_face_layer__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/WatchFaceLayer", b"valueOf", b"(Ljava/lang/String;)Landroidx/wear/watchface/style/WatchFaceLayer;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/WatchFaceLayer#valueOf(java.lang.String)>
pub fn WatchFaceLayer::value_of(name : String) -> WatchFaceLayer? {
  let args = m_watch_face_layer__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_watch_face_layer__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_watch_face_layer__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(WatchFaceLayer::from_jobject(obj))
  }
}

///|
let m_watch_face_layer__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/WatchFaceLayer", b"values", b"()[Landroidx/wear/watchface/style/WatchFaceLayer;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/WatchFaceLayer#values()>
pub fn WatchFaceLayer::values() -> @JniRuntime.JObjectArray[WatchFaceLayer]? {
  let value = m_watch_face_layer__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceLayer::cast(
  obj : T,
) -> WatchFaceLayer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn WatchFaceLayer::name(self : WatchFaceLayer) -> String {
  let super_ : @JavaLang.Enum[WatchFaceLayer] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn WatchFaceLayer::ordinal(self : WatchFaceLayer) -> Int32 {
  let super_ : @JavaLang.Enum[WatchFaceLayer] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn WatchFaceLayer::to_string_(self : WatchFaceLayer) -> String {
  let super_ : @JavaLang.Enum[WatchFaceLayer] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WatchFaceLayer::equals(
  self : WatchFaceLayer,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[WatchFaceLayer] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn WatchFaceLayer::hash_code(self : WatchFaceLayer) -> Int32 {
  let super_ : @JavaLang.Enum[WatchFaceLayer] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn WatchFaceLayer::clone(
  self : WatchFaceLayer,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[WatchFaceLayer] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsWatchFaceLayer] WatchFaceLayer::compare_to(
  self : WatchFaceLayer,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[WatchFaceLayer] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_watch_face_layer())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn WatchFaceLayer::declaring_class(
  self : WatchFaceLayer,
) -> @JavaLang.Class[WatchFaceLayer] {
  let super_ : @JavaLang.Enum[WatchFaceLayer] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn WatchFaceLayer::finalize(self : WatchFaceLayer) -> Unit {
  let super_ : @JavaLang.Enum[WatchFaceLayer] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
