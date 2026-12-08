///|
/// Builder for `FloatFormatOp`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.FloatFormatOp.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$FloatFormatOp$Builder
pub struct DynamicBuilders_FloatFormatOp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_FloatFormatOp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_FloatFormatOp_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_FloatFormatOp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_FloatFormatOp_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$FloatFormatOp$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_FloatFormatOp_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_FloatFormatOp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_FloatFormatOp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_FloatFormatOp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_FloatFormatOp_Builder with Eq::{equal, not_equal}

///|
pub extend DynamicBuilders_FloatFormatOp_Builder with Hash::{hash_combine, hash}

///|
pub extend DynamicBuilders_FloatFormatOp_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicBuilders_FloatFormatOp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_FloatFormatOp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_FloatFormatOp_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicBuilders_FloatFormatOp_Builder {
  fn as_dynamic_builders_float_format_op_builder(Self) -> DynamicBuilders_FloatFormatOp_Builder
}

///|
pub impl IsDynamicBuilders_FloatFormatOp_Builder for DynamicBuilders_FloatFormatOp_Builder with fn as_dynamic_builders_float_format_op_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_FloatFormatOp_Builder with IsDynamicBuilders_FloatFormatOp_Builder::{
  as_dynamic_builders_float_format_op_builder,
}

///|
pub impl IsDynamicBuilders_DynamicString_Builder for DynamicBuilders_FloatFormatOp_Builder with fn as_dynamic_builders_dynamic_string_builder(
  self,
) {
  DynamicBuilders_DynamicString_Builder::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_FloatFormatOp_Builder with IsDynamicBuilders_DynamicString_Builder::{
  as_dynamic_builders_dynamic_string_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_FloatFormatOp_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_FloatFormatOp_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_float_format_op_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$FloatFormatOp$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.FloatFormatOp.Builder#Builder()>
pub fn DynamicBuilders_FloatFormatOp_Builder::new() -> DynamicBuilders_FloatFormatOp_Builder {
  let made = m_dynamic_builders_float_format_op_builder__new.invoke_new_0()
  match made {
    Some(obj) => DynamicBuilders_FloatFormatOp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_FloatFormatOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dynamic_builders_float_format_op_builder__set_grouping_used : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$FloatFormatOp$Builder",
  b"setGroupingUsed", b"(Z)Landroidx/wear/protolayout/expression/DynamicBuilders$FloatFormatOp$Builder;",
  false,
)

///|
/// Sets digit grouping used.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.FloatFormatOp.Builder#setGroupingUsed(boolean)>
pub fn DynamicBuilders_FloatFormatOp_Builder::set_grouping_used(
  self : DynamicBuilders_FloatFormatOp_Builder,
  grouping_used : Bool,
) -> DynamicBuilders_FloatFormatOp_Builder {
  let args = m_dynamic_builders_float_format_op_builder__set_grouping_used.borrow_args(
    1,
  )
  args.set_bool(0, grouping_used)
  let value = m_dynamic_builders_float_format_op_builder__set_grouping_used.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_float_format_op_builder__set_grouping_used.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_FloatFormatOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_FloatFormatOp_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_float_format_op_builder__set_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$FloatFormatOp$Builder",
  b"setInput", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$FloatFormatOp$Builder;",
  false,
)

///|
/// Sets the source of Float data to convert to a string.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.FloatFormatOp.Builder#setInput(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_FloatFormatOp_Builder::set_input(
  self : DynamicBuilders_FloatFormatOp_Builder,
  input : T,
) -> DynamicBuilders_FloatFormatOp_Builder {
  let value = m_dynamic_builders_float_format_op_builder__set_input.invoke_obj_obj(
    self.0,
    input.as_dynamic_builders_dynamic_float().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_FloatFormatOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_FloatFormatOp_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_float_format_op_builder__set_max_fraction_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$FloatFormatOp$Builder",
  b"setMaxFractionDigits", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$FloatFormatOp$Builder;",
  false,
)

///|
/// Sets maximum fraction digits.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.FloatFormatOp.Builder#setMaxFractionDigits(int)>
pub fn DynamicBuilders_FloatFormatOp_Builder::set_max_fraction_digits(
  self : DynamicBuilders_FloatFormatOp_Builder,
  max_fraction_digits : Int32,
) -> DynamicBuilders_FloatFormatOp_Builder {
  let value = m_dynamic_builders_float_format_op_builder__set_max_fraction_digits.invoke_obj_i32(
    self.0,
    max_fraction_digits,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_FloatFormatOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_FloatFormatOp_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_float_format_op_builder__set_min_fraction_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$FloatFormatOp$Builder",
  b"setMinFractionDigits", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$FloatFormatOp$Builder;",
  false,
)

///|
/// Sets minimum fraction digits.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.FloatFormatOp.Builder#setMinFractionDigits(int)>
pub fn DynamicBuilders_FloatFormatOp_Builder::set_min_fraction_digits(
  self : DynamicBuilders_FloatFormatOp_Builder,
  min_fraction_digits : Int32,
) -> DynamicBuilders_FloatFormatOp_Builder {
  let value = m_dynamic_builders_float_format_op_builder__set_min_fraction_digits.invoke_obj_i32(
    self.0,
    min_fraction_digits,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_FloatFormatOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_FloatFormatOp_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_float_format_op_builder__set_min_integer_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$FloatFormatOp$Builder",
  b"setMinIntegerDigits", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$FloatFormatOp$Builder;",
  false,
)

///|
/// Sets minimum integer digits.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.FloatFormatOp.Builder#setMinIntegerDigits(int)>
pub fn DynamicBuilders_FloatFormatOp_Builder::set_min_integer_digits(
  self : DynamicBuilders_FloatFormatOp_Builder,
  min_integer_digits : Int32,
) -> DynamicBuilders_FloatFormatOp_Builder {
  let value = m_dynamic_builders_float_format_op_builder__set_min_integer_digits.invoke_obj_i32(
    self.0,
    min_integer_digits,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_FloatFormatOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_FloatFormatOp_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_FloatFormatOp_Builder::cast(
  obj : T,
) -> DynamicBuilders_FloatFormatOp_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
