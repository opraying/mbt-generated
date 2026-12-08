///|
/// The name of the parent class is an homage to the work of Thomas Porter and Tom Duff, presented in their seminal 1984 paper titled "Compositing Digital Images".
/// signature: Ljava/lang/Enum<Landroid/graphics/PorterDuff$Mode;>;
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode>
/// java: android.graphics.PorterDuff$Mode
pub struct PorterDuff_Mode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PorterDuff_Mode with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PorterDuff_Mode with fn from_jobject(obj) {
  PorterDuff_Mode(obj)
}

///|
pub impl @JniRuntime.JavaObject for PorterDuff_Mode with fn static_class_name() {
  Some(b"android/graphics/PorterDuff$Mode")
}

///|
pub impl Eq for PorterDuff_Mode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PorterDuff_Mode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PorterDuff_Mode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PorterDuff_Mode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PorterDuff_Mode with Eq::{equal, not_equal}

///|
pub extend PorterDuff_Mode with Hash::{hash_combine, hash}

///|
pub extend PorterDuff_Mode with Show::{output, to_string}

///|
pub impl @debug.Debug for PorterDuff_Mode with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PorterDuff_Mode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PorterDuff_Mode with @debug.Debug::{to_repr}

///|
pub(open) trait IsPorterDuff_Mode {
  fn as_porter_duff_mode(Self) -> PorterDuff_Mode
}

///|
pub impl IsPorterDuff_Mode for PorterDuff_Mode with fn as_porter_duff_mode(self) {
  self
}

///|
pub extend PorterDuff_Mode with IsPorterDuff_Mode::{as_porter_duff_mode}

///|
pub impl @JavaIo.IsSerializable for PorterDuff_Mode with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend PorterDuff_Mode with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for PorterDuff_Mode with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend PorterDuff_Mode with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for PorterDuff_Mode with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend PorterDuff_Mode with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for PorterDuff_Mode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PorterDuff_Mode with @JavaLang.IsObject::{as_object}

///|
let f_porter_duff_mode__add : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PorterDuff$Mode", b"ADD", b"Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#ADD>
pub fn PorterDuff_Mode::get_add() -> PorterDuff_Mode {
  match f_porter_duff_mode__add.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PorterDuff_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PorterDuff_Mode::from_jobject(obj)
  }
}

///|
let f_porter_duff_mode__clear : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PorterDuff$Mode", b"CLEAR", b"Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#CLEAR>
pub fn PorterDuff_Mode::get_clear() -> PorterDuff_Mode {
  match f_porter_duff_mode__clear.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PorterDuff_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PorterDuff_Mode::from_jobject(obj)
  }
}

///|
let f_porter_duff_mode__darken : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PorterDuff$Mode", b"DARKEN", b"Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#DARKEN>
pub fn PorterDuff_Mode::get_darken() -> PorterDuff_Mode {
  match f_porter_duff_mode__darken.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PorterDuff_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PorterDuff_Mode::from_jobject(obj)
  }
}

///|
let f_porter_duff_mode__dst : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PorterDuff$Mode", b"DST", b"Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#DST>
pub fn PorterDuff_Mode::get_dst() -> PorterDuff_Mode {
  match f_porter_duff_mode__dst.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PorterDuff_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PorterDuff_Mode::from_jobject(obj)
  }
}

///|
let f_porter_duff_mode__dst_atop : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PorterDuff$Mode", b"DST_ATOP", b"Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#DST_ATOP>
pub fn PorterDuff_Mode::get_dst_atop() -> PorterDuff_Mode {
  match f_porter_duff_mode__dst_atop.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PorterDuff_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PorterDuff_Mode::from_jobject(obj)
  }
}

///|
let f_porter_duff_mode__dst_in : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PorterDuff$Mode", b"DST_IN", b"Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#DST_IN>
pub fn PorterDuff_Mode::get_dst_in() -> PorterDuff_Mode {
  match f_porter_duff_mode__dst_in.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PorterDuff_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PorterDuff_Mode::from_jobject(obj)
  }
}

///|
let f_porter_duff_mode__dst_out : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PorterDuff$Mode", b"DST_OUT", b"Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#DST_OUT>
pub fn PorterDuff_Mode::get_dst_out() -> PorterDuff_Mode {
  match f_porter_duff_mode__dst_out.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PorterDuff_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PorterDuff_Mode::from_jobject(obj)
  }
}

///|
let f_porter_duff_mode__dst_over : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PorterDuff$Mode", b"DST_OVER", b"Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#DST_OVER>
pub fn PorterDuff_Mode::get_dst_over() -> PorterDuff_Mode {
  match f_porter_duff_mode__dst_over.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PorterDuff_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PorterDuff_Mode::from_jobject(obj)
  }
}

///|
let f_porter_duff_mode__lighten : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PorterDuff$Mode", b"LIGHTEN", b"Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#LIGHTEN>
pub fn PorterDuff_Mode::get_lighten() -> PorterDuff_Mode {
  match f_porter_duff_mode__lighten.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PorterDuff_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PorterDuff_Mode::from_jobject(obj)
  }
}

///|
let f_porter_duff_mode__multiply : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PorterDuff$Mode", b"MULTIPLY", b"Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#MULTIPLY>
pub fn PorterDuff_Mode::get_multiply() -> PorterDuff_Mode {
  match f_porter_duff_mode__multiply.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PorterDuff_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PorterDuff_Mode::from_jobject(obj)
  }
}

///|
let f_porter_duff_mode__overlay : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PorterDuff$Mode", b"OVERLAY", b"Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#OVERLAY>
pub fn PorterDuff_Mode::get_overlay() -> PorterDuff_Mode {
  match f_porter_duff_mode__overlay.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PorterDuff_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PorterDuff_Mode::from_jobject(obj)
  }
}

///|
let f_porter_duff_mode__screen : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PorterDuff$Mode", b"SCREEN", b"Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#SCREEN>
pub fn PorterDuff_Mode::get_screen() -> PorterDuff_Mode {
  match f_porter_duff_mode__screen.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PorterDuff_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PorterDuff_Mode::from_jobject(obj)
  }
}

///|
let f_porter_duff_mode__src : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PorterDuff$Mode", b"SRC", b"Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#SRC>
pub fn PorterDuff_Mode::get_src() -> PorterDuff_Mode {
  match f_porter_duff_mode__src.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PorterDuff_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PorterDuff_Mode::from_jobject(obj)
  }
}

///|
let f_porter_duff_mode__src_atop : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PorterDuff$Mode", b"SRC_ATOP", b"Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#SRC_ATOP>
pub fn PorterDuff_Mode::get_src_atop() -> PorterDuff_Mode {
  match f_porter_duff_mode__src_atop.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PorterDuff_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PorterDuff_Mode::from_jobject(obj)
  }
}

///|
let f_porter_duff_mode__src_in : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PorterDuff$Mode", b"SRC_IN", b"Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#SRC_IN>
pub fn PorterDuff_Mode::get_src_in() -> PorterDuff_Mode {
  match f_porter_duff_mode__src_in.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PorterDuff_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PorterDuff_Mode::from_jobject(obj)
  }
}

///|
let f_porter_duff_mode__src_out : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PorterDuff$Mode", b"SRC_OUT", b"Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#SRC_OUT>
pub fn PorterDuff_Mode::get_src_out() -> PorterDuff_Mode {
  match f_porter_duff_mode__src_out.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PorterDuff_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PorterDuff_Mode::from_jobject(obj)
  }
}

///|
let f_porter_duff_mode__src_over : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PorterDuff$Mode", b"SRC_OVER", b"Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#SRC_OVER>
pub fn PorterDuff_Mode::get_src_over() -> PorterDuff_Mode {
  match f_porter_duff_mode__src_over.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PorterDuff_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PorterDuff_Mode::from_jobject(obj)
  }
}

///|
let f_porter_duff_mode__xor : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PorterDuff$Mode", b"XOR", b"Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#XOR>
pub fn PorterDuff_Mode::get_xor() -> PorterDuff_Mode {
  match f_porter_duff_mode__xor.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PorterDuff_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PorterDuff_Mode::from_jobject(obj)
  }
}

///|
let m_porter_duff_mode__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PorterDuff$Mode", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#valueOf(java.lang.String)>
pub fn PorterDuff_Mode::value_of(name : String) -> PorterDuff_Mode? {
  let args = m_porter_duff_mode__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_porter_duff_mode__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_porter_duff_mode__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(PorterDuff_Mode::from_jobject(obj))
  }
}

///|
let m_porter_duff_mode__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PorterDuff$Mode", b"values", b"()[Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff.Mode#values()>
pub fn PorterDuff_Mode::values() -> @JniRuntime.JObjectArray[PorterDuff_Mode]? {
  let value = m_porter_duff_mode__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PorterDuff_Mode::cast(
  obj : T,
) -> PorterDuff_Mode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn PorterDuff_Mode::name(self : PorterDuff_Mode) -> String {
  let super_ : @JavaLang.Enum[PorterDuff_Mode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn PorterDuff_Mode::ordinal(self : PorterDuff_Mode) -> Int32 {
  let super_ : @JavaLang.Enum[PorterDuff_Mode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn PorterDuff_Mode::to_string_(self : PorterDuff_Mode) -> String {
  let super_ : @JavaLang.Enum[PorterDuff_Mode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PorterDuff_Mode::equals(
  self : PorterDuff_Mode,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[PorterDuff_Mode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn PorterDuff_Mode::hash_code(self : PorterDuff_Mode) -> Int32 {
  let super_ : @JavaLang.Enum[PorterDuff_Mode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn PorterDuff_Mode::clone(
  self : PorterDuff_Mode,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[PorterDuff_Mode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsPorterDuff_Mode] PorterDuff_Mode::compare_to(
  self : PorterDuff_Mode,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[PorterDuff_Mode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_porter_duff_mode())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn PorterDuff_Mode::declaring_class(
  self : PorterDuff_Mode,
) -> @JavaLang.Class[PorterDuff_Mode] {
  let super_ : @JavaLang.Enum[PorterDuff_Mode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn PorterDuff_Mode::finalize(self : PorterDuff_Mode) -> Unit {
  let super_ : @JavaLang.Enum[PorterDuff_Mode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
