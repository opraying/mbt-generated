///|
/// Controls how the gradient is oriented relative to the drawable's bounds
/// signature: Ljava/lang/Enum<Landroid/graphics/drawable/GradientDrawable$Orientation;>;
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable.Orientation>
/// java: android.graphics.drawable.GradientDrawable$Orientation
pub struct GradientDrawable_Orientation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GradientDrawable_Orientation with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GradientDrawable_Orientation with fn from_jobject(
  obj,
) {
  GradientDrawable_Orientation(obj)
}

///|
pub impl @JniRuntime.JavaObject for GradientDrawable_Orientation with fn static_class_name() {
  Some(b"android/graphics/drawable/GradientDrawable$Orientation")
}

///|
pub impl Eq for GradientDrawable_Orientation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GradientDrawable_Orientation with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GradientDrawable_Orientation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GradientDrawable_Orientation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GradientDrawable_Orientation with Eq::{equal, not_equal}

///|
pub extend GradientDrawable_Orientation with Hash::{hash_combine, hash}

///|
pub extend GradientDrawable_Orientation with Show::{output, to_string}

///|
pub impl @debug.Debug for GradientDrawable_Orientation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GradientDrawable_Orientation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GradientDrawable_Orientation with @debug.Debug::{to_repr}

///|
pub(open) trait IsGradientDrawable_Orientation {
  fn as_gradient_drawable_orientation(Self) -> GradientDrawable_Orientation
}

///|
pub impl IsGradientDrawable_Orientation for GradientDrawable_Orientation with fn as_gradient_drawable_orientation(
  self,
) {
  self
}

///|
pub extend GradientDrawable_Orientation with IsGradientDrawable_Orientation::{
  as_gradient_drawable_orientation,
}

///|
pub impl @JavaIo.IsSerializable for GradientDrawable_Orientation with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend GradientDrawable_Orientation with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for GradientDrawable_Orientation with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend GradientDrawable_Orientation with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for GradientDrawable_Orientation with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend GradientDrawable_Orientation with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for GradientDrawable_Orientation with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GradientDrawable_Orientation with @JavaLang.IsObject::{as_object}

///|
let f_gradient_drawable_orientation__bl_tr : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/drawable/GradientDrawable$Orientation", b"BL_TR", b"Landroid/graphics/drawable/GradientDrawable$Orientation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable.Orientation#BL_TR>
pub fn GradientDrawable_Orientation::get_bl_tr() -> GradientDrawable_Orientation {
  match f_gradient_drawable_orientation__bl_tr.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      GradientDrawable_Orientation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GradientDrawable_Orientation::from_jobject(obj)
  }
}

///|
let f_gradient_drawable_orientation__bottom_top : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/drawable/GradientDrawable$Orientation", b"BOTTOM_TOP", b"Landroid/graphics/drawable/GradientDrawable$Orientation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable.Orientation#BOTTOM_TOP>
pub fn GradientDrawable_Orientation::get_bottom_top() -> GradientDrawable_Orientation {
  match f_gradient_drawable_orientation__bottom_top.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      GradientDrawable_Orientation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GradientDrawable_Orientation::from_jobject(obj)
  }
}

///|
let f_gradient_drawable_orientation__br_tl : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/drawable/GradientDrawable$Orientation", b"BR_TL", b"Landroid/graphics/drawable/GradientDrawable$Orientation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable.Orientation#BR_TL>
pub fn GradientDrawable_Orientation::get_br_tl() -> GradientDrawable_Orientation {
  match f_gradient_drawable_orientation__br_tl.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      GradientDrawable_Orientation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GradientDrawable_Orientation::from_jobject(obj)
  }
}

///|
let f_gradient_drawable_orientation__left_right : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/drawable/GradientDrawable$Orientation", b"LEFT_RIGHT", b"Landroid/graphics/drawable/GradientDrawable$Orientation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable.Orientation#LEFT_RIGHT>
pub fn GradientDrawable_Orientation::get_left_right() -> GradientDrawable_Orientation {
  match f_gradient_drawable_orientation__left_right.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      GradientDrawable_Orientation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GradientDrawable_Orientation::from_jobject(obj)
  }
}

///|
let f_gradient_drawable_orientation__right_left : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/drawable/GradientDrawable$Orientation", b"RIGHT_LEFT", b"Landroid/graphics/drawable/GradientDrawable$Orientation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable.Orientation#RIGHT_LEFT>
pub fn GradientDrawable_Orientation::get_right_left() -> GradientDrawable_Orientation {
  match f_gradient_drawable_orientation__right_left.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      GradientDrawable_Orientation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GradientDrawable_Orientation::from_jobject(obj)
  }
}

///|
let f_gradient_drawable_orientation__tl_br : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/drawable/GradientDrawable$Orientation", b"TL_BR", b"Landroid/graphics/drawable/GradientDrawable$Orientation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable.Orientation#TL_BR>
pub fn GradientDrawable_Orientation::get_tl_br() -> GradientDrawable_Orientation {
  match f_gradient_drawable_orientation__tl_br.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      GradientDrawable_Orientation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GradientDrawable_Orientation::from_jobject(obj)
  }
}

///|
let f_gradient_drawable_orientation__top_bottom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/drawable/GradientDrawable$Orientation", b"TOP_BOTTOM", b"Landroid/graphics/drawable/GradientDrawable$Orientation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable.Orientation#TOP_BOTTOM>
pub fn GradientDrawable_Orientation::get_top_bottom() -> GradientDrawable_Orientation {
  match f_gradient_drawable_orientation__top_bottom.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      GradientDrawable_Orientation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GradientDrawable_Orientation::from_jobject(obj)
  }
}

///|
let f_gradient_drawable_orientation__tr_bl : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/drawable/GradientDrawable$Orientation", b"TR_BL", b"Landroid/graphics/drawable/GradientDrawable$Orientation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable.Orientation#TR_BL>
pub fn GradientDrawable_Orientation::get_tr_bl() -> GradientDrawable_Orientation {
  match f_gradient_drawable_orientation__tr_bl.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      GradientDrawable_Orientation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GradientDrawable_Orientation::from_jobject(obj)
  }
}

///|
let m_gradient_drawable_orientation__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable$Orientation", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/drawable/GradientDrawable$Orientation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable.Orientation#valueOf(java.lang.String)>
pub fn GradientDrawable_Orientation::value_of(
  name : String,
) -> GradientDrawable_Orientation? {
  let args = m_gradient_drawable_orientation__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_gradient_drawable_orientation__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_gradient_drawable_orientation__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(GradientDrawable_Orientation::from_jobject(obj))
  }
}

///|
let m_gradient_drawable_orientation__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable$Orientation", b"values", b"()[Landroid/graphics/drawable/GradientDrawable$Orientation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable.Orientation#values()>
pub fn GradientDrawable_Orientation::values() -> @JniRuntime.JObjectArray[
  GradientDrawable_Orientation,
]? {
  let value = m_gradient_drawable_orientation__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] GradientDrawable_Orientation::cast(
  obj : T,
) -> GradientDrawable_Orientation? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn GradientDrawable_Orientation::name(
  self : GradientDrawable_Orientation,
) -> String {
  let super_ : @JavaLang.Enum[GradientDrawable_Orientation] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn GradientDrawable_Orientation::ordinal(
  self : GradientDrawable_Orientation,
) -> Int32 {
  let super_ : @JavaLang.Enum[GradientDrawable_Orientation] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn GradientDrawable_Orientation::to_string_(
  self : GradientDrawable_Orientation,
) -> String {
  let super_ : @JavaLang.Enum[GradientDrawable_Orientation] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] GradientDrawable_Orientation::equals(
  self : GradientDrawable_Orientation,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[GradientDrawable_Orientation] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn GradientDrawable_Orientation::hash_code(
  self : GradientDrawable_Orientation,
) -> Int32 {
  let super_ : @JavaLang.Enum[GradientDrawable_Orientation] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn GradientDrawable_Orientation::clone(
  self : GradientDrawable_Orientation,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[GradientDrawable_Orientation] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsGradientDrawable_Orientation] GradientDrawable_Orientation::compare_to(
  self : GradientDrawable_Orientation,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[GradientDrawable_Orientation] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_gradient_drawable_orientation())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn GradientDrawable_Orientation::declaring_class(
  self : GradientDrawable_Orientation,
) -> @JavaLang.Class[GradientDrawable_Orientation] {
  let super_ : @JavaLang.Enum[GradientDrawable_Orientation] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn GradientDrawable_Orientation::finalize(
  self : GradientDrawable_Orientation,
) -> Unit {
  let super_ : @JavaLang.Enum[GradientDrawable_Orientation] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
