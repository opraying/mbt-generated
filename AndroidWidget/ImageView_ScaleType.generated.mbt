///|
/// Options for scaling the bounds of an image to the bounds of this view.
/// signature: Ljava/lang/Enum<Landroid/widget/ImageView$ScaleType;>;
/// Docs: <https://developer.android.com/reference/android/widget/ImageView.ScaleType>
/// java: android.widget.ImageView$ScaleType
pub struct ImageView_ScaleType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImageView_ScaleType with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImageView_ScaleType with fn from_jobject(
  obj,
) {
  ImageView_ScaleType(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImageView_ScaleType with fn static_class_name() {
  Some(b"android/widget/ImageView$ScaleType")
}

///|
pub impl Eq for ImageView_ScaleType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImageView_ScaleType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImageView_ScaleType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImageView_ScaleType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImageView_ScaleType with Eq::{equal, not_equal}

///|
pub extend ImageView_ScaleType with Hash::{hash_combine, hash}

///|
pub extend ImageView_ScaleType with Show::{output, to_string}

///|
pub impl @debug.Debug for ImageView_ScaleType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ImageView_ScaleType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ImageView_ScaleType with @debug.Debug::{to_repr}

///|
pub(open) trait IsImageView_ScaleType {
  fn as_image_view_scale_type(Self) -> ImageView_ScaleType
}

///|
pub impl IsImageView_ScaleType for ImageView_ScaleType with fn as_image_view_scale_type(
  self,
) {
  self
}

///|
pub extend ImageView_ScaleType with IsImageView_ScaleType::{
  as_image_view_scale_type,
}

///|
pub impl @JavaIo.IsSerializable for ImageView_ScaleType with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ImageView_ScaleType with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for ImageView_ScaleType with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ImageView_ScaleType with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for ImageView_ScaleType with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend ImageView_ScaleType with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for ImageView_ScaleType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImageView_ScaleType with @JavaLang.IsObject::{as_object}

///|
let f_image_view_scale_type__center : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/ImageView$ScaleType", b"CENTER", b"Landroid/widget/ImageView$ScaleType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView.ScaleType#CENTER>
pub fn ImageView_ScaleType::get_center() -> ImageView_ScaleType {
  match f_image_view_scale_type__center.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ImageView_ScaleType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageView_ScaleType::from_jobject(obj)
  }
}

///|
let f_image_view_scale_type__center_crop : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/ImageView$ScaleType", b"CENTER_CROP", b"Landroid/widget/ImageView$ScaleType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView.ScaleType#CENTER_CROP>
pub fn ImageView_ScaleType::get_center_crop() -> ImageView_ScaleType {
  match f_image_view_scale_type__center_crop.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ImageView_ScaleType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageView_ScaleType::from_jobject(obj)
  }
}

///|
let f_image_view_scale_type__center_inside : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/ImageView$ScaleType", b"CENTER_INSIDE", b"Landroid/widget/ImageView$ScaleType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView.ScaleType#CENTER_INSIDE>
pub fn ImageView_ScaleType::get_center_inside() -> ImageView_ScaleType {
  match f_image_view_scale_type__center_inside.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ImageView_ScaleType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageView_ScaleType::from_jobject(obj)
  }
}

///|
let f_image_view_scale_type__fit_center : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/ImageView$ScaleType", b"FIT_CENTER", b"Landroid/widget/ImageView$ScaleType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView.ScaleType#FIT_CENTER>
pub fn ImageView_ScaleType::get_fit_center() -> ImageView_ScaleType {
  match f_image_view_scale_type__fit_center.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ImageView_ScaleType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageView_ScaleType::from_jobject(obj)
  }
}

///|
let f_image_view_scale_type__fit_end : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/ImageView$ScaleType", b"FIT_END", b"Landroid/widget/ImageView$ScaleType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView.ScaleType#FIT_END>
pub fn ImageView_ScaleType::get_fit_end() -> ImageView_ScaleType {
  match f_image_view_scale_type__fit_end.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ImageView_ScaleType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageView_ScaleType::from_jobject(obj)
  }
}

///|
let f_image_view_scale_type__fit_start : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/ImageView$ScaleType", b"FIT_START", b"Landroid/widget/ImageView$ScaleType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView.ScaleType#FIT_START>
pub fn ImageView_ScaleType::get_fit_start() -> ImageView_ScaleType {
  match f_image_view_scale_type__fit_start.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ImageView_ScaleType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageView_ScaleType::from_jobject(obj)
  }
}

///|
let f_image_view_scale_type__fit_xy : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/ImageView$ScaleType", b"FIT_XY", b"Landroid/widget/ImageView$ScaleType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView.ScaleType#FIT_XY>
pub fn ImageView_ScaleType::get_fit_xy() -> ImageView_ScaleType {
  match f_image_view_scale_type__fit_xy.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ImageView_ScaleType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageView_ScaleType::from_jobject(obj)
  }
}

///|
let f_image_view_scale_type__matrix : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/ImageView$ScaleType", b"MATRIX", b"Landroid/widget/ImageView$ScaleType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView.ScaleType#MATRIX>
pub fn ImageView_ScaleType::get_matrix() -> ImageView_ScaleType {
  match f_image_view_scale_type__matrix.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ImageView_ScaleType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageView_ScaleType::from_jobject(obj)
  }
}

///|
let m_image_view_scale_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ImageView$ScaleType", b"valueOf", b"(Ljava/lang/String;)Landroid/widget/ImageView$ScaleType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView.ScaleType#valueOf(java.lang.String)>
pub fn ImageView_ScaleType::value_of(name : String) -> ImageView_ScaleType? {
  let args = m_image_view_scale_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_image_view_scale_type__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_image_view_scale_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(ImageView_ScaleType::from_jobject(obj))
  }
}

///|
let m_image_view_scale_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ImageView$ScaleType", b"values", b"()[Landroid/widget/ImageView$ScaleType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView.ScaleType#values()>
pub fn ImageView_ScaleType::values() -> @JniRuntime.JObjectArray[
  ImageView_ScaleType,
]? {
  let value = m_image_view_scale_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ImageView_ScaleType::cast(
  obj : T,
) -> ImageView_ScaleType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn ImageView_ScaleType::name(self : ImageView_ScaleType) -> String {
  let super_ : @JavaLang.Enum[ImageView_ScaleType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn ImageView_ScaleType::ordinal(self : ImageView_ScaleType) -> Int32 {
  let super_ : @JavaLang.Enum[ImageView_ScaleType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn ImageView_ScaleType::to_string_(self : ImageView_ScaleType) -> String {
  let super_ : @JavaLang.Enum[ImageView_ScaleType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ImageView_ScaleType::equals(
  self : ImageView_ScaleType,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[ImageView_ScaleType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn ImageView_ScaleType::hash_code(self : ImageView_ScaleType) -> Int32 {
  let super_ : @JavaLang.Enum[ImageView_ScaleType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn ImageView_ScaleType::clone(
  self : ImageView_ScaleType,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[ImageView_ScaleType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsImageView_ScaleType] ImageView_ScaleType::compare_to(
  self : ImageView_ScaleType,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[ImageView_ScaleType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_image_view_scale_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn ImageView_ScaleType::declaring_class(
  self : ImageView_ScaleType,
) -> @JavaLang.Class[ImageView_ScaleType] {
  let super_ : @JavaLang.Enum[ImageView_ScaleType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn ImageView_ScaleType::finalize(self : ImageView_ScaleType) -> Unit {
  let super_ : @JavaLang.Enum[ImageView_ScaleType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
