///|
/// Added in 2.0
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties>
/// java: androidx.constraintlayout.widget.ConstraintProperties
pub struct ConstraintProperties(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConstraintProperties with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConstraintProperties with fn from_jobject(
  obj,
) {
  ConstraintProperties(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConstraintProperties with fn static_class_name() {
  Some(b"androidx/constraintlayout/widget/ConstraintProperties")
}

///|
pub impl Eq for ConstraintProperties with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConstraintProperties with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConstraintProperties with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConstraintProperties with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConstraintProperties with Eq::{equal, not_equal}

///|
pub extend ConstraintProperties with Hash::{hash_combine, hash}

///|
pub extend ConstraintProperties with Show::{output, to_string}

///|
pub impl @debug.Debug for ConstraintProperties with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConstraintProperties",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConstraintProperties with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraintProperties {
  fn as_constraint_properties(Self) -> ConstraintProperties
}

///|
pub impl IsConstraintProperties for ConstraintProperties with fn as_constraint_properties(
  self,
) {
  self
}

///|
pub extend ConstraintProperties with IsConstraintProperties::{
  as_constraint_properties,
}

///|
pub impl @JavaLang.IsObject for ConstraintProperties with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConstraintProperties with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#BASELINE>
pub const ConstraintProperties_BASELINE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#BOTTOM>
pub const ConstraintProperties_BOTTOM : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#END>
pub const ConstraintProperties_END : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#LEFT>
pub const ConstraintProperties_LEFT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#MATCH_CONSTRAINT>
pub const ConstraintProperties_MATCH_CONSTRAINT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#MATCH_CONSTRAINT_SPREAD>
pub const ConstraintProperties_MATCH_CONSTRAINT_SPREAD : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#MATCH_CONSTRAINT_WRAP>
pub const ConstraintProperties_MATCH_CONSTRAINT_WRAP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#PARENT_ID>
pub const ConstraintProperties_PARENT_ID : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#RIGHT>
pub const ConstraintProperties_RIGHT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#START>
pub const ConstraintProperties_START : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#TOP>
pub const ConstraintProperties_TOP : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#UNSET>
pub const ConstraintProperties_UNSET : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#WRAP_CONTENT>
pub const ConstraintProperties_WRAP_CONTENT : Int32 = -2

///|
let m_constraint_properties__add_to_horizontal_chain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"addToHorizontalChain",
  b"(II)Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// Adds the view to a horizontal chain.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#addToHorizontalChain(int,%20int)>
pub fn ConstraintProperties::add_to_horizontal_chain(
  self : ConstraintProperties,
  left_id : Int32,
  right_id : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__add_to_horizontal_chain.invoke_obj_i32_i32(
    self.0,
    left_id,
    right_id,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__add_to_horizontal_chain_rtl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"addToHorizontalChainRTL",
  b"(II)Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// Adds the view to a horizontal chain using RTL attributes.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#addToHorizontalChainRTL(int,%20int)>
pub fn ConstraintProperties::add_to_horizontal_chain_rtl(
  self : ConstraintProperties,
  left_id : Int32,
  right_id : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__add_to_horizontal_chain_rtl.invoke_obj_i32_i32(
    self.0,
    left_id,
    right_id,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__add_to_vertical_chain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"addToVerticalChain",
  b"(II)Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// Adds a view to a vertical chain.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#addToVerticalChain(int,%20int)>
pub fn ConstraintProperties::add_to_vertical_chain(
  self : ConstraintProperties,
  top_id : Int32,
  bottom_id : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__add_to_vertical_chain.invoke_obj_i32_i32(
    self.0,
    top_id,
    bottom_id,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"alpha", b"(F)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Adjust the alpha of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#alpha(float)>
pub fn ConstraintProperties::alpha(
  self : ConstraintProperties,
  alpha : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__alpha.borrow_args(1)
  args.set_f32(0, alpha)
  let value = m_constraint_properties__alpha.invoke_obj(self.0, args)
  m_constraint_properties__alpha.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"apply", b"()V", false,
)

///|
/// Should be called to apply the changes currently a no op in place for subclasses and future use
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#apply()>
pub fn ConstraintProperties::apply(self : ConstraintProperties) -> Unit {
  m_constraint_properties__apply.invoke_void_0(self.0)
}

///|
let m_constraint_properties__center : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"center", b"(IIIIIIF)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Center view between the other two widgets.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#center(int,%20int,%20int,%20int,%20int,%20int,%20float)>
pub fn ConstraintProperties::center(
  self : ConstraintProperties,
  first_id : Int32,
  first_side : Int32,
  first_margin : Int32,
  second_id : Int32,
  second_side : Int32,
  second_margin : Int32,
  bias : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__center.borrow_args(7)
  args.set_i32(0, first_id)
  args.set_i32(1, first_side)
  args.set_i32(2, first_margin)
  args.set_i32(3, second_id)
  args.set_i32(4, second_side)
  args.set_i32(5, second_margin)
  args.set_f32(6, bias)
  let value = m_constraint_properties__center.invoke_obj(self.0, args)
  m_constraint_properties__center.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__center_horizontally : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"centerHorizontally",
  b"(I)Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// Centers the view horizontally relative to toView's position.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#centerHorizontally(int)>
pub fn ConstraintProperties::center_horizontally(
  self : ConstraintProperties,
  to_view : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__center_horizontally.invoke_obj_i32(
    self.0,
    to_view,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__center_horizontally_int_int_int_int_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"centerHorizontally",
  b"(IIIIIIF)Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// Centers the widget horizontally to the left and right side on another widgets sides.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#centerHorizontally(int,%20int,%20int,%20int,%20int,%20int,%20float)>
pub fn ConstraintProperties::center_horizontally_int_int_int_int_int_float(
  self : ConstraintProperties,
  left_id : Int32,
  left_side : Int32,
  left_margin : Int32,
  right_id : Int32,
  right_side : Int32,
  right_margin : Int32,
  bias : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__center_horizontally_int_int_int_int_int_float.borrow_args(
    7,
  )
  args.set_i32(0, left_id)
  args.set_i32(1, left_side)
  args.set_i32(2, left_margin)
  args.set_i32(3, right_id)
  args.set_i32(4, right_side)
  args.set_i32(5, right_margin)
  args.set_f32(6, bias)
  let value = m_constraint_properties__center_horizontally_int_int_int_int_int_float.invoke_obj(
    self.0,
    args,
  )
  m_constraint_properties__center_horizontally_int_int_int_int_int_float.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__center_horizontally_rtl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"centerHorizontallyRtl",
  b"(I)Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// Centers the view horizontally relative to toView's position.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#centerHorizontallyRtl(int)>
pub fn ConstraintProperties::center_horizontally_rtl(
  self : ConstraintProperties,
  to_view : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__center_horizontally_rtl.invoke_obj_i32(
    self.0,
    to_view,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__center_horizontally_rtl_int_int_int_int_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"centerHorizontallyRtl",
  b"(IIIIIIF)Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// Centers the widgets horizontally to the left and right side on another widgets sides.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#centerHorizontallyRtl(int,%20int,%20int,%20int,%20int,%20int,%20float)>
pub fn ConstraintProperties::center_horizontally_rtl_int_int_int_int_int_float(
  self : ConstraintProperties,
  start_id : Int32,
  start_side : Int32,
  start_margin : Int32,
  end_id : Int32,
  end_side : Int32,
  end_margin : Int32,
  bias : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__center_horizontally_rtl_int_int_int_int_int_float.borrow_args(
    7,
  )
  args.set_i32(0, start_id)
  args.set_i32(1, start_side)
  args.set_i32(2, start_margin)
  args.set_i32(3, end_id)
  args.set_i32(4, end_side)
  args.set_i32(5, end_margin)
  args.set_f32(6, bias)
  let value = m_constraint_properties__center_horizontally_rtl_int_int_int_int_int_float.invoke_obj(
    self.0,
    args,
  )
  m_constraint_properties__center_horizontally_rtl_int_int_int_int_int_float.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__center_vertically : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"centerVertically",
  b"(I)Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// Centers the view vertically relative to toView's position.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#centerVertically(int)>
pub fn ConstraintProperties::center_vertically(
  self : ConstraintProperties,
  to_view : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__center_vertically.invoke_obj_i32(
    self.0,
    to_view,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__center_vertically_int_int_int_int_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"centerVertically",
  b"(IIIIIIF)Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// Centers the widgets Vertically to the top and bottom side on another widgets sides.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#centerVertically(int,%20int,%20int,%20int,%20int,%20int,%20float)>
pub fn ConstraintProperties::center_vertically_int_int_int_int_int_float(
  self : ConstraintProperties,
  top_id : Int32,
  top_side : Int32,
  top_margin : Int32,
  bottom_id : Int32,
  bottom_side : Int32,
  bottom_margin : Int32,
  bias : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__center_vertically_int_int_int_int_int_float.borrow_args(
    7,
  )
  args.set_i32(0, top_id)
  args.set_i32(1, top_side)
  args.set_i32(2, top_margin)
  args.set_i32(3, bottom_id)
  args.set_i32(4, bottom_side)
  args.set_i32(5, bottom_margin)
  args.set_f32(6, bias)
  let value = m_constraint_properties__center_vertically_int_int_int_int_int_float.invoke_obj(
    self.0,
    args,
  )
  m_constraint_properties__center_vertically_int_int_int_int_int_float.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"connect", b"(IIII)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Create a constraint between two widgets.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#connect(int,%20int,%20int,%20int)>
pub fn ConstraintProperties::connect(
  self : ConstraintProperties,
  start_side : Int32,
  end_id : Int32,
  end_side : Int32,
  margin : Int32,
) -> ConstraintProperties? {
  let args = m_constraint_properties__connect.borrow_args(4)
  args.set_i32(0, start_side)
  args.set_i32(1, end_id)
  args.set_i32(2, end_side)
  args.set_i32(3, margin)
  let value = m_constraint_properties__connect.invoke_obj(self.0, args)
  m_constraint_properties__connect.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__constrain_default_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"constrainDefaultHeight",
  b"(I)Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// Sets how the height is calculated ether MATCH_CONSTRAINT_WRAP or MATCH_CONSTRAINT_SPREAD.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#constrainDefaultHeight(int)>
pub fn ConstraintProperties::constrain_default_height(
  self : ConstraintProperties,
  height : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__constrain_default_height.invoke_obj_i32(
    self.0,
    height,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__constrain_default_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"constrainDefaultWidth",
  b"(I)Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// Sets how the width is calculated ether MATCH_CONSTRAINT_WRAP or MATCH_CONSTRAINT_SPREAD.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#constrainDefaultWidth(int)>
pub fn ConstraintProperties::constrain_default_width(
  self : ConstraintProperties,
  width : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__constrain_default_width.invoke_obj_i32(
    self.0,
    width,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__constrain_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"constrainHeight", b"(I)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Sets the height of the view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#constrainHeight(int)>
pub fn ConstraintProperties::constrain_height(
  self : ConstraintProperties,
  height : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__constrain_height.invoke_obj_i32(
    self.0,
    height,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__constrain_max_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"constrainMaxHeight",
  b"(I)Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// Sets the maximum height of the view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#constrainMaxHeight(int)>
pub fn ConstraintProperties::constrain_max_height(
  self : ConstraintProperties,
  height : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__constrain_max_height.invoke_obj_i32(
    self.0,
    height,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__constrain_max_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"constrainMaxWidth",
  b"(I)Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// Sets the maximum width of the view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#constrainMaxWidth(int)>
pub fn ConstraintProperties::constrain_max_width(
  self : ConstraintProperties,
  width : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__constrain_max_width.invoke_obj_i32(
    self.0,
    width,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__constrain_min_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"constrainMinHeight",
  b"(I)Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// Sets the minimum height of the view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#constrainMinHeight(int)>
pub fn ConstraintProperties::constrain_min_height(
  self : ConstraintProperties,
  height : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__constrain_min_height.invoke_obj_i32(
    self.0,
    height,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__constrain_min_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"constrainMinWidth",
  b"(I)Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// Sets the minimum width of the view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#constrainMinWidth(int)>
pub fn ConstraintProperties::constrain_min_width(
  self : ConstraintProperties,
  width : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__constrain_min_width.invoke_obj_i32(
    self.0,
    width,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__constrain_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"constrainWidth", b"(I)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Sets the width of the view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#constrainWidth(int)>
pub fn ConstraintProperties::constrain_width(
  self : ConstraintProperties,
  width : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__constrain_width.invoke_obj_i32(
    self.0,
    width,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__dimension_ratio : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"dimensionRatio", b"(Ljava/lang/String;)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Constrains the views aspect ratio.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#dimensionRatio(java.lang.String)>
pub fn ConstraintProperties::dimension_ratio(
  self : ConstraintProperties,
  ratio : String,
) -> ConstraintProperties? {
  let args = m_constraint_properties__dimension_ratio.borrow_args(1)
  args.set_string(0, ratio)
  let value = m_constraint_properties__dimension_ratio.invoke_obj(self.0, args)
  args.drop_locals()
  m_constraint_properties__dimension_ratio.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"elevation", b"(F)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Set the elevation of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#elevation(float)>
pub fn ConstraintProperties::elevation(
  self : ConstraintProperties,
  elevation : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__elevation.borrow_args(1)
  args.set_f32(0, elevation)
  let value = m_constraint_properties__elevation.invoke_obj(self.0, args)
  m_constraint_properties__elevation.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__gone_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"goneMargin", b"(II)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Sets the gone margin.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#goneMargin(int,%20int)>
pub fn ConstraintProperties::gone_margin(
  self : ConstraintProperties,
  anchor : Int32,
  value : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__gone_margin.invoke_obj_i32_i32(
    self.0,
    anchor,
    value,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__horizontal_bias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"horizontalBias", b"(F)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Adjust the horizontal bias of the view (used with views constrained on left and right).
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#horizontalBias(float)>
pub fn ConstraintProperties::horizontal_bias(
  self : ConstraintProperties,
  bias : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__horizontal_bias.borrow_args(1)
  args.set_f32(0, bias)
  let value = m_constraint_properties__horizontal_bias.invoke_obj(self.0, args)
  m_constraint_properties__horizontal_bias.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__horizontal_chain_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"horizontalChainStyle",
  b"(I)Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// How the elements of the horizontal chain will be positioned.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#horizontalChainStyle(int)>
pub fn ConstraintProperties::horizontal_chain_style(
  self : ConstraintProperties,
  chain_style : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__horizontal_chain_style.invoke_obj_i32(
    self.0,
    chain_style,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__horizontal_weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"horizontalWeight",
  b"(F)Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// The child's weight that we can use to distribute the available horizontal space in a chain, if the dimension behaviour is set to MATCH_CONSTRAINT
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#horizontalWeight(float)>
pub fn ConstraintProperties::horizontal_weight(
  self : ConstraintProperties,
  weight : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__horizontal_weight.borrow_args(1)
  args.set_f32(0, weight)
  let value = m_constraint_properties__horizontal_weight.invoke_obj(
    self.0,
    args,
  )
  m_constraint_properties__horizontal_weight.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"margin", b"(II)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Sets the margin.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#margin(int,%20int)>
pub fn ConstraintProperties::margin(
  self : ConstraintProperties,
  anchor : Int32,
  value : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__margin.invoke_obj_i32_i32(
    self.0,
    anchor,
    value,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"<init>", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#ConstraintProperties(android.view.View)>
pub fn[T : @AndroidView.IsView] ConstraintProperties::new(
  view : T,
) -> ConstraintProperties {
  let made = m_constraint_properties__new.invoke_new_obj(
    view.as_view().as_jobject(),
  )
  match made {
    Some(obj) => ConstraintProperties::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConstraintProperties::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraint_properties__remove_constraints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"removeConstraints",
  b"(I)Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// Remove a constraint from this view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#removeConstraints(int)>
pub fn ConstraintProperties::remove_constraints(
  self : ConstraintProperties,
  anchor : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__remove_constraints.invoke_obj_i32(
    self.0,
    anchor,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__remove_from_horizontal_chain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"removeFromHorizontalChain",
  b"()Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// Removes a view from a vertical chain.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#removeFromHorizontalChain()>
pub fn ConstraintProperties::remove_from_horizontal_chain(
  self : ConstraintProperties,
) -> ConstraintProperties? {
  let value = m_constraint_properties__remove_from_horizontal_chain.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__remove_from_vertical_chain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"removeFromVerticalChain",
  b"()Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// Removes a view from a vertical chain.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#removeFromVerticalChain()>
pub fn ConstraintProperties::remove_from_vertical_chain(
  self : ConstraintProperties,
) -> ConstraintProperties? {
  let value = m_constraint_properties__remove_from_vertical_chain.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__rotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"rotation", b"(F)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Adjust the post-layout rotation about the Z axis of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#rotation(float)>
pub fn ConstraintProperties::rotation(
  self : ConstraintProperties,
  rotation : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__rotation.borrow_args(1)
  args.set_f32(0, rotation)
  let value = m_constraint_properties__rotation.invoke_obj(self.0, args)
  m_constraint_properties__rotation.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__rotation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"rotationX", b"(F)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Adjust the post-layout rotation about the X axis of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#rotationX(float)>
pub fn ConstraintProperties::rotation_x(
  self : ConstraintProperties,
  rotation_x : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__rotation_x.borrow_args(1)
  args.set_f32(0, rotation_x)
  let value = m_constraint_properties__rotation_x.invoke_obj(self.0, args)
  m_constraint_properties__rotation_x.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__rotation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"rotationY", b"(F)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Adjust the post-layout rotation about the Y axis of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#rotationY(float)>
pub fn ConstraintProperties::rotation_y(
  self : ConstraintProperties,
  rotation_y : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__rotation_y.borrow_args(1)
  args.set_f32(0, rotation_y)
  let value = m_constraint_properties__rotation_y.invoke_obj(self.0, args)
  m_constraint_properties__rotation_y.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"scaleX", b"(F)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Adjust the post-layout scale in X of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#scaleX(float)>
pub fn ConstraintProperties::scale_x(
  self : ConstraintProperties,
  scale_x : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__scale_x.borrow_args(1)
  args.set_f32(0, scale_x)
  let value = m_constraint_properties__scale_x.invoke_obj(self.0, args)
  m_constraint_properties__scale_x.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__scale_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"scaleY", b"(F)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Adjust the post-layout scale in Y of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#scaleY(float)>
pub fn ConstraintProperties::scale_y(
  self : ConstraintProperties,
  scale_y : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__scale_y.borrow_args(1)
  args.set_f32(0, scale_y)
  let value = m_constraint_properties__scale_y.invoke_obj(self.0, args)
  m_constraint_properties__scale_y.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__transform_pivot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"transformPivot", b"(FF)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Set X and Y location of the pivot point around which the view will rotate and scale.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#transformPivot(float,%20float)>
pub fn ConstraintProperties::transform_pivot(
  self : ConstraintProperties,
  transform_pivot_x : Float,
  transform_pivot_y : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__transform_pivot.borrow_args(2)
  args.set_f32(0, transform_pivot_x)
  args.set_f32(1, transform_pivot_y)
  let value = m_constraint_properties__transform_pivot.invoke_obj(self.0, args)
  m_constraint_properties__transform_pivot.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__transform_pivot_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"transformPivotX", b"(F)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Set X location of the pivot point around which the view will rotate and scale.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#transformPivotX(float)>
pub fn ConstraintProperties::transform_pivot_x(
  self : ConstraintProperties,
  transform_pivot_x : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__transform_pivot_x.borrow_args(1)
  args.set_f32(0, transform_pivot_x)
  let value = m_constraint_properties__transform_pivot_x.invoke_obj(
    self.0,
    args,
  )
  m_constraint_properties__transform_pivot_x.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__transform_pivot_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"transformPivotY", b"(F)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Set Y location of the pivot point around which the view will rotate and scale.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#transformPivotY(float)>
pub fn ConstraintProperties::transform_pivot_y(
  self : ConstraintProperties,
  transform_pivot_y : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__transform_pivot_y.borrow_args(1)
  args.set_f32(0, transform_pivot_y)
  let value = m_constraint_properties__transform_pivot_y.invoke_obj(
    self.0,
    args,
  )
  m_constraint_properties__transform_pivot_y.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__translation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"translation", b"(FF)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Adjust the post-layout X and Y translation of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#translation(float,%20float)>
pub fn ConstraintProperties::translation(
  self : ConstraintProperties,
  translation_x : Float,
  translation_y : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__translation.borrow_args(2)
  args.set_f32(0, translation_x)
  args.set_f32(1, translation_y)
  let value = m_constraint_properties__translation.invoke_obj(self.0, args)
  m_constraint_properties__translation.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__translation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"translationX", b"(F)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Adjust the post-layout X translation of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#translationX(float)>
pub fn ConstraintProperties::translation_x(
  self : ConstraintProperties,
  translation_x : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__translation_x.borrow_args(1)
  args.set_f32(0, translation_x)
  let value = m_constraint_properties__translation_x.invoke_obj(self.0, args)
  m_constraint_properties__translation_x.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__translation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"translationY", b"(F)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Adjust the post-layout Y translation of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#translationY(float)>
pub fn ConstraintProperties::translation_y(
  self : ConstraintProperties,
  translation_y : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__translation_y.borrow_args(1)
  args.set_f32(0, translation_y)
  let value = m_constraint_properties__translation_y.invoke_obj(self.0, args)
  m_constraint_properties__translation_y.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__translation_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"translationZ", b"(F)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Adjust the post-layout translation in Z of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#translationZ(float)>
pub fn ConstraintProperties::translation_z(
  self : ConstraintProperties,
  translation_z : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__translation_z.borrow_args(1)
  args.set_f32(0, translation_z)
  let value = m_constraint_properties__translation_z.invoke_obj(self.0, args)
  m_constraint_properties__translation_z.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__vertical_bias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"verticalBias", b"(F)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Adjust the vertical bias of the view (used with views constrained on left and right).
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#verticalBias(float)>
pub fn ConstraintProperties::vertical_bias(
  self : ConstraintProperties,
  bias : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__vertical_bias.borrow_args(1)
  args.set_f32(0, bias)
  let value = m_constraint_properties__vertical_bias.invoke_obj(self.0, args)
  m_constraint_properties__vertical_bias.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__vertical_chain_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"verticalChainStyle",
  b"(I)Landroidx/constraintlayout/widget/ConstraintProperties;", false,
)

///|
/// How the elements of the vertical chain will be positioned.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#verticalChainStyle(int)>
pub fn ConstraintProperties::vertical_chain_style(
  self : ConstraintProperties,
  chain_style : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__vertical_chain_style.invoke_obj_i32(
    self.0,
    chain_style,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__vertical_weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"verticalWeight", b"(F)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// The child's weight that we can use to distribute the available vertical space in a chain, if the dimension behaviour is set to MATCH_CONSTRAINT
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#verticalWeight(float)>
pub fn ConstraintProperties::vertical_weight(
  self : ConstraintProperties,
  weight : Float,
) -> ConstraintProperties? {
  let args = m_constraint_properties__vertical_weight.borrow_args(1)
  args.set_f32(0, weight)
  let value = m_constraint_properties__vertical_weight.invoke_obj(self.0, args)
  m_constraint_properties__vertical_weight.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
let m_constraint_properties__visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintProperties", b"visibility", b"(I)Landroidx/constraintlayout/widget/ConstraintProperties;",
  false,
)

///|
/// Adjust the visibility of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintProperties#visibility(int)>
pub fn ConstraintProperties::visibility(
  self : ConstraintProperties,
  visibility : Int32,
) -> ConstraintProperties? {
  let value = m_constraint_properties__visibility.invoke_obj_i32(
    self.0,
    visibility,
  )
  match value {
    None => None
    Some(obj) => Some(ConstraintProperties::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ConstraintProperties::cast(
  obj : T,
) -> ConstraintProperties? {
  @JniRuntime.cast(obj.as_jobject())
}
