///|
/// Builder to create `FloatFormatter` objects.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat.FloatFormatter.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$DynamicFloat$FloatFormatter$Builder
pub struct DynamicBuilders_DynamicFloat_FloatFormatter_Builder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicFloat_FloatFormatter_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicFloat_FloatFormatter_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_DynamicFloat_FloatFormatter_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicFloat_FloatFormatter_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat$FloatFormatter$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_DynamicFloat_FloatFormatter_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_DynamicFloat_FloatFormatter_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_DynamicFloat_FloatFormatter_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_DynamicFloat_FloatFormatter_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_DynamicFloat_FloatFormatter_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicBuilders_DynamicFloat_FloatFormatter_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_DynamicFloat_FloatFormatter_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicBuilders_DynamicFloat_FloatFormatter_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_DynamicFloat_FloatFormatter_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_DynamicFloat_FloatFormatter_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicBuilders_DynamicFloat_FloatFormatter_Builder {
  fn as_dynamic_builders_dynamic_float_float_formatter_builder(Self) -> DynamicBuilders_DynamicFloat_FloatFormatter_Builder
}

///|
pub impl IsDynamicBuilders_DynamicFloat_FloatFormatter_Builder for DynamicBuilders_DynamicFloat_FloatFormatter_Builder with fn as_dynamic_builders_dynamic_float_float_formatter_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_DynamicFloat_FloatFormatter_Builder with IsDynamicBuilders_DynamicFloat_FloatFormatter_Builder::{
  as_dynamic_builders_dynamic_float_float_formatter_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_DynamicFloat_FloatFormatter_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicFloat_FloatFormatter_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_dynamic_float_float_formatter_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat$FloatFormatter$Builder",
  b"build", b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat$FloatFormatter;",
  false,
)

///|
/// Builds an instance with values accumulated in this Builder.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat.FloatFormatter.Builder#build()>
pub fn DynamicBuilders_DynamicFloat_FloatFormatter_Builder::build(
  self : DynamicBuilders_DynamicFloat_FloatFormatter_Builder,
) -> DynamicBuilders_DynamicFloat_FloatFormatter {
  let value = m_dynamic_builders_dynamic_float_float_formatter_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat_FloatFormatter::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_DynamicFloat_FloatFormatter::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float_float_formatter_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat$FloatFormatter$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat.FloatFormatter.Builder#Builder()>
pub fn DynamicBuilders_DynamicFloat_FloatFormatter_Builder::new() -> DynamicBuilders_DynamicFloat_FloatFormatter_Builder {
  let made = m_dynamic_builders_dynamic_float_float_formatter_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      DynamicBuilders_DynamicFloat_FloatFormatter_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat_FloatFormatter_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dynamic_builders_dynamic_float_float_formatter_builder__set_grouping_used : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat$FloatFormatter$Builder",
  b"setGroupingUsed", b"(Z)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat$FloatFormatter$Builder;",
  false,
)

///|
/// Sets whether grouping is used for the formatter.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat.FloatFormatter.Builder#setGroupingUsed(boolean)>
pub fn DynamicBuilders_DynamicFloat_FloatFormatter_Builder::set_grouping_used(
  self : DynamicBuilders_DynamicFloat_FloatFormatter_Builder,
  grouping_used : Bool,
) -> DynamicBuilders_DynamicFloat_FloatFormatter_Builder {
  let args = m_dynamic_builders_dynamic_float_float_formatter_builder__set_grouping_used.borrow_args(
    1,
  )
  args.set_bool(0, grouping_used)
  let value = m_dynamic_builders_dynamic_float_float_formatter_builder__set_grouping_used.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_float_float_formatter_builder__set_grouping_used.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat_FloatFormatter_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DynamicBuilders_DynamicFloat_FloatFormatter_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float_float_formatter_builder__set_max_fraction_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat$FloatFormatter$Builder",
  b"setMaxFractionDigits", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat$FloatFormatter$Builder;",
  false,
)

///|
/// Sets maximum number of fraction digits for the formatter.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat.FloatFormatter.Builder#setMaxFractionDigits(int)>
pub fn DynamicBuilders_DynamicFloat_FloatFormatter_Builder::set_max_fraction_digits(
  self : DynamicBuilders_DynamicFloat_FloatFormatter_Builder,
  max_fraction_digits : Int32,
) -> DynamicBuilders_DynamicFloat_FloatFormatter_Builder {
  let value = m_dynamic_builders_dynamic_float_float_formatter_builder__set_max_fraction_digits.invoke_obj_i32(
    self.0,
    max_fraction_digits,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat_FloatFormatter_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DynamicBuilders_DynamicFloat_FloatFormatter_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float_float_formatter_builder__set_min_fraction_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat$FloatFormatter$Builder",
  b"setMinFractionDigits", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat$FloatFormatter$Builder;",
  false,
)

///|
/// Sets minimum number of fraction digits for the formatter.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat.FloatFormatter.Builder#setMinFractionDigits(int)>
pub fn DynamicBuilders_DynamicFloat_FloatFormatter_Builder::set_min_fraction_digits(
  self : DynamicBuilders_DynamicFloat_FloatFormatter_Builder,
  min_fraction_digits : Int32,
) -> DynamicBuilders_DynamicFloat_FloatFormatter_Builder {
  let value = m_dynamic_builders_dynamic_float_float_formatter_builder__set_min_fraction_digits.invoke_obj_i32(
    self.0,
    min_fraction_digits,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat_FloatFormatter_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DynamicBuilders_DynamicFloat_FloatFormatter_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float_float_formatter_builder__set_min_integer_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat$FloatFormatter$Builder",
  b"setMinIntegerDigits", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat$FloatFormatter$Builder;",
  false,
)

///|
/// Sets minimum number of integer digits for the formatter.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat.FloatFormatter.Builder#setMinIntegerDigits(int)>
pub fn DynamicBuilders_DynamicFloat_FloatFormatter_Builder::set_min_integer_digits(
  self : DynamicBuilders_DynamicFloat_FloatFormatter_Builder,
  min_integer_digits : Int32,
) -> DynamicBuilders_DynamicFloat_FloatFormatter_Builder {
  let value = m_dynamic_builders_dynamic_float_float_formatter_builder__set_min_integer_digits.invoke_obj_i32(
    self.0,
    min_integer_digits,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat_FloatFormatter_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DynamicBuilders_DynamicFloat_FloatFormatter_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_DynamicFloat_FloatFormatter_Builder::cast(
  obj : T,
) -> DynamicBuilders_DynamicFloat_FloatFormatter_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
