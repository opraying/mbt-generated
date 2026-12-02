/// Defines a set of constraints to be used with `ConstraintLayout`.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet>
/// java: androidx.constraintlayout.widget.ConstraintSet
pub struct ConstraintSet(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ConstraintSet with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ConstraintSet with from_jobject(obj) {
  ConstraintSet(obj)
}

pub impl @JniRuntime.JavaObject for ConstraintSet with static_class_name() {
  Some(b"androidx/constraintlayout/widget/ConstraintSet")
}

pub impl Eq for ConstraintSet with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ConstraintSet with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ConstraintSet with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ConstraintSet with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ConstraintSet with Eq::{equal, not_equal}

pub extend ConstraintSet with Hash::{hash_combine, hash}

pub extend ConstraintSet with Show::{output, to_string}

pub impl @debug.Debug for ConstraintSet with to_repr(self) {
  @debug.Repr::opaque_("ConstraintSet", @debug.Repr::literal(self.0.to_string()))
}

pub extend ConstraintSet with @debug.Debug::{to_repr}

pub(open) trait IsConstraintSet {
  as_constraint_set(Self) -> ConstraintSet
}

pub impl IsConstraintSet for ConstraintSet with as_constraint_set(self) {
  self
}

pub extend ConstraintSet with IsConstraintSet::{as_constraint_set}

pub impl @JavaLang.IsObject for ConstraintSet with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ConstraintSet with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#BASELINE>
pub const ConstraintSet_BASELINE : Int = 5

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#BOTTOM>
pub const ConstraintSet_BOTTOM : Int = 4

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#CHAIN_PACKED>
pub const ConstraintSet_CHAIN_PACKED : Int = 2

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#CHAIN_SPREAD>
pub const ConstraintSet_CHAIN_SPREAD : Int = 0

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#CHAIN_SPREAD_INSIDE>
pub const ConstraintSet_CHAIN_SPREAD_INSIDE : Int = 1

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#CIRCLE_REFERENCE>
pub const ConstraintSet_CIRCLE_REFERENCE : Int = 8

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#END>
pub const ConstraintSet_END : Int = 7

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#GONE>
pub const ConstraintSet_GONE : Int = 8

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#HORIZONTAL>
pub const ConstraintSet_HORIZONTAL : Int = 0

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#HORIZONTAL_GUIDELINE>
pub const ConstraintSet_HORIZONTAL_GUIDELINE : Int = 0

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#INVISIBLE>
pub const ConstraintSet_INVISIBLE : Int = 4

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#LEFT>
pub const ConstraintSet_LEFT : Int = 1

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#MATCH_CONSTRAINT>
pub const ConstraintSet_MATCH_CONSTRAINT : Int = 0

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#MATCH_CONSTRAINT_PERCENT>
pub const ConstraintSet_MATCH_CONSTRAINT_PERCENT : Int = 2

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#MATCH_CONSTRAINT_SPREAD>
pub const ConstraintSet_MATCH_CONSTRAINT_SPREAD : Int = 0

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#MATCH_CONSTRAINT_WRAP>
pub const ConstraintSet_MATCH_CONSTRAINT_WRAP : Int = 1

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#PARENT_ID>
pub const ConstraintSet_PARENT_ID : Int = 0

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#RIGHT>
pub const ConstraintSet_RIGHT : Int = 2

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#ROTATE_LEFT_OF_PORTRATE>
pub const ConstraintSet_ROTATE_LEFT_OF_PORTRATE : Int = 4

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#ROTATE_NONE>
pub const ConstraintSet_ROTATE_NONE : Int = 0

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#ROTATE_PORTRATE_OF_LEFT>
pub const ConstraintSet_ROTATE_PORTRATE_OF_LEFT : Int = 2

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#ROTATE_PORTRATE_OF_RIGHT>
pub const ConstraintSet_ROTATE_PORTRATE_OF_RIGHT : Int = 1

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#ROTATE_RIGHT_OF_PORTRATE>
pub const ConstraintSet_ROTATE_RIGHT_OF_PORTRATE : Int = 3

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#START>
pub const ConstraintSet_START : Int = 6

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#TOP>
pub const ConstraintSet_TOP : Int = 3

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#UNSET>
pub const ConstraintSet_UNSET : Int = -1

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#VERTICAL>
pub const ConstraintSet_VERTICAL : Int = 1

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#VERTICAL_GUIDELINE>
pub const ConstraintSet_VERTICAL_GUIDELINE : Int = 1

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#VISIBILITY_MODE_IGNORE>
pub const ConstraintSet_VISIBILITY_MODE_IGNORE : Int = 1

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#VISIBILITY_MODE_NORMAL>
pub const ConstraintSet_VISIBILITY_MODE_NORMAL : Int = 0

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#VISIBLE>
pub const ConstraintSet_VISIBLE : Int = 0

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#WRAP_CONTENT>
pub const ConstraintSet_WRAP_CONTENT : Int = -2

let f_constraint_set__derived_state : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"derivedState", b"Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#derivedState>
pub fn ConstraintSet::get_derived_state(self : ConstraintSet) -> String? {
  match f_constraint_set__derived_state.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

pub fn ConstraintSet::set_derived_state(self : ConstraintSet, value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_constraint_set__derived_state.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

let f_constraint_set__m_id_string : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"mIdString", b"Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#mIdString>
pub fn ConstraintSet::get_m_id_string(self : ConstraintSet) -> String? {
  match f_constraint_set__m_id_string.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

pub fn ConstraintSet::set_m_id_string(self : ConstraintSet, value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_constraint_set__m_id_string.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

let f_constraint_set__m_rotate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"mRotate", b"I", false)
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#mRotate>
pub fn ConstraintSet::get_m_rotate(self : ConstraintSet) -> Int {
  f_constraint_set__m_rotate.get_i32(self.0)
}

pub fn ConstraintSet::set_m_rotate(self : ConstraintSet, value : Int) -> Unit {
  f_constraint_set__m_rotate.set_i32(self.0, value)
}

let m_constraint_set__add_color_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"addColorAttributes", b"([Ljava/lang/String;)V", false)
/// Add attribute of type Color
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#addColorAttributes(java.lang.String[])>
pub fn ConstraintSet::add_color_attributes(self : ConstraintSet, attribute_name : @JniRuntime.JObjectArray[@JavaLang.JString]) -> Unit {
  m_constraint_set__add_color_attributes.invoke_void_obj(self.0, attribute_name.as_jobject())
}

let m_constraint_set__add_float_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"addFloatAttributes", b"([Ljava/lang/String;)V", false)
/// Add attribute of type float
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#addFloatAttributes(java.lang.String[])>
pub fn ConstraintSet::add_float_attributes(self : ConstraintSet, attribute_name : @JniRuntime.JObjectArray[@JavaLang.JString]) -> Unit {
  m_constraint_set__add_float_attributes.invoke_void_obj(self.0, attribute_name.as_jobject())
}

let m_constraint_set__add_int_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"addIntAttributes", b"([Ljava/lang/String;)V", false)
/// Add attribute of type Int
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#addIntAttributes(java.lang.String[])>
pub fn ConstraintSet::add_int_attributes(self : ConstraintSet, attribute_name : @JniRuntime.JObjectArray[@JavaLang.JString]) -> Unit {
  m_constraint_set__add_int_attributes.invoke_void_obj(self.0, attribute_name.as_jobject())
}

let m_constraint_set__add_string_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"addStringAttributes", b"([Ljava/lang/String;)V", false)
/// Add attribute of type string
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#addStringAttributes(java.lang.String[])>
pub fn ConstraintSet::add_string_attributes(self : ConstraintSet, attribute_name : @JniRuntime.JObjectArray[@JavaLang.JString]) -> Unit {
  m_constraint_set__add_string_attributes.invoke_void_obj(self.0, attribute_name.as_jobject())
}

let m_constraint_set__add_to_horizontal_chain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"addToHorizontalChain", b"(III)V", false)
/// Adds a view to a horizontal chain.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#addToHorizontalChain(int,%20int,%20int)>
pub fn ConstraintSet::add_to_horizontal_chain(self : ConstraintSet, view_id : Int, left_id : Int, right_id : Int) -> Unit {
  let args = m_constraint_set__add_to_horizontal_chain.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_i32(1, left_id)
  args.set_i32(2, right_id)
  m_constraint_set__add_to_horizontal_chain.invoke_void(self.0, args)
  m_constraint_set__add_to_horizontal_chain.release_args()
}

let m_constraint_set__add_to_horizontal_chain_rtl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"addToHorizontalChainRTL", b"(III)V", false)
/// Adds a view to a horizontal chain.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#addToHorizontalChainRTL(int,%20int,%20int)>
pub fn ConstraintSet::add_to_horizontal_chain_rtl(self : ConstraintSet, view_id : Int, left_id : Int, right_id : Int) -> Unit {
  let args = m_constraint_set__add_to_horizontal_chain_rtl.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_i32(1, left_id)
  args.set_i32(2, right_id)
  m_constraint_set__add_to_horizontal_chain_rtl.invoke_void(self.0, args)
  m_constraint_set__add_to_horizontal_chain_rtl.release_args()
}

let m_constraint_set__add_to_vertical_chain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"addToVerticalChain", b"(III)V", false)
/// Adds a view to a vertical chain.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#addToVerticalChain(int,%20int,%20int)>
pub fn ConstraintSet::add_to_vertical_chain(self : ConstraintSet, view_id : Int, top_id : Int, bottom_id : Int) -> Unit {
  let args = m_constraint_set__add_to_vertical_chain.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_i32(1, top_id)
  args.set_i32(2, bottom_id)
  m_constraint_set__add_to_vertical_chain.invoke_void(self.0, args)
  m_constraint_set__add_to_vertical_chain.release_args()
}

let m_constraint_set__apply_custom_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"applyCustomAttributes", b"(Landroidx/constraintlayout/widget/ConstraintLayout;)V", false)
/// Apply custom attributes alone
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#applyCustomAttributes(androidx.constraintlayout.widget.ConstraintLayout)>
pub fn[T : IsConstraintLayout] ConstraintSet::apply_custom_attributes(self : ConstraintSet, constraint_layout : T) -> Unit {
  m_constraint_set__apply_custom_attributes.invoke_void_obj(self.0, constraint_layout.as_constraint_layout().as_jobject())
}

let m_constraint_set__apply_delta_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"applyDeltaFrom", b"(Landroidx/constraintlayout/widget/ConstraintSet;)V", false)
/// Get the delta form the ConstraintSet and aplly to this
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#applyDeltaFrom(androidx.constraintlayout.widget.ConstraintSet)>
pub fn[T : IsConstraintSet] ConstraintSet::apply_delta_from(self : ConstraintSet, cs : T) -> Unit {
  m_constraint_set__apply_delta_from.invoke_void_obj(self.0, cs.as_constraint_set().as_jobject())
}

let m_constraint_set__apply_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"applyTo", b"(Landroidx/constraintlayout/widget/ConstraintLayout;)V", false)
/// Apply the constraints to a ConstraintLayout.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#applyTo(androidx.constraintlayout.widget.ConstraintLayout)>
pub fn[T : IsConstraintLayout] ConstraintSet::apply_to(self : ConstraintSet, constraint_layout : T) -> Unit {
  m_constraint_set__apply_to.invoke_void_obj(self.0, constraint_layout.as_constraint_layout().as_jobject())
}

let m_constraint_set__apply_to_helper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"applyToHelper", b"(Landroidx/constraintlayout/widget/ConstraintHelper;Landroidx/constraintlayout/core/widgets/ConstraintWidget;Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;Landroid/util/SparseArray;)V", false)
/// Apply Layout to Helper widget
/// signature: (Landroidx/constraintlayout/widget/ConstraintHelper;Landroidx/constraintlayout/core/widgets/ConstraintWidget;Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;Landroid/util/SparseArray<Landroidx/constraintlayout/core/widgets/ConstraintWidget;>;)V
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#applyToHelper(androidx.constraintlayout.widget.ConstraintHelper,%20androidx.constraintlayout.core.widgets.ConstraintWidget,%20androidx.constraintlayout.widget.ConstraintLayout.LayoutParams,%20android.util.SparseArray)>
pub fn[T0 : IsConstraintHelper, T1 : @AndroidxConstraintlayoutCoreWidgets.IsConstraintWidget, T2 : IsConstraintLayout_LayoutParams, T3 : @AndroidUtil.IsSparseArray] ConstraintSet::apply_to_helper(self : ConstraintSet, helper : T0, child : T1, layout_params : T2, map_id_to_widget : T3) -> Unit {
  let args = m_constraint_set__apply_to_helper.borrow_args(4)
  let held0 = helper.as_constraint_helper().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_constraint_widget().as_jobject()
  args.set_obj(1, held1)
  let held2 = layout_params.as_constraint_layout_layout_params().as_jobject()
  args.set_obj(2, held2)
  let held3 = map_id_to_widget.as_sparse_array().as_jobject()
  args.set_obj(3, held3)
  m_constraint_set__apply_to_helper.invoke_void(self.0, args)
  m_constraint_set__apply_to_helper.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

let m_constraint_set__apply_to_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"applyToLayoutParams", b"(ILandroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;)V", false)
/// Fill in a ConstraintLayout LayoutParam based on the id.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#applyToLayoutParams(int,%20androidx.constraintlayout.widget.ConstraintLayout.LayoutParams)>
pub fn[T : IsConstraintLayout_LayoutParams] ConstraintSet::apply_to_layout_params(self : ConstraintSet, id : Int, layout_params : T) -> Unit {
  let args = m_constraint_set__apply_to_layout_params.borrow_args(2)
  args.set_i32(0, id)
  let held1 = layout_params.as_constraint_layout_layout_params().as_jobject()
  args.set_obj(1, held1)
  m_constraint_set__apply_to_layout_params.invoke_void(self.0, args)
  m_constraint_set__apply_to_layout_params.release_args()
  @JniRuntime.keepalive(held1)
}

let m_constraint_set__apply_to_without_custom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"applyToWithoutCustom", b"(Landroidx/constraintlayout/widget/ConstraintLayout;)V", false)
/// Apply the constraints to a ConstraintLayout.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#applyToWithoutCustom(androidx.constraintlayout.widget.ConstraintLayout)>
pub fn[T : IsConstraintLayout] ConstraintSet::apply_to_without_custom(self : ConstraintSet, constraint_layout : T) -> Unit {
  m_constraint_set__apply_to_without_custom.invoke_void_obj(self.0, constraint_layout.as_constraint_layout().as_jobject())
}

let m_constraint_set__build_delta : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"buildDelta", b"(Landroid/content/Context;Lorg/xmlpull/v1/XmlPullParser;)Landroidx/constraintlayout/widget/ConstraintSet$Constraint;", true)
/// Used to read a ConstraintDelta
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#buildDelta(android.content.Context,%20org.xmlpull.v1.XmlPullParser)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @OrgXmlpullV1.IsXmlPullParser] ConstraintSet::build_delta(context : T0, parser : T1) -> ConstraintSet_Constraint? {
  let args = m_constraint_set__build_delta.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let value = m_constraint_set__build_delta.invoke_static_obj(args)
  m_constraint_set__build_delta.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ConstraintSet_Constraint::from_jobject(obj))
  }
}

let m_constraint_set__center : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"center", b"(IIIIIIIF)V", false)
/// Center widget between the other two widgets.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#center(int,%20int,%20int,%20int,%20int,%20int,%20int,%20float)>
pub fn ConstraintSet::center(self : ConstraintSet, center_id : Int, first_id : Int, first_side : Int, first_margin : Int, second_id : Int, second_side : Int, second_margin : Int, bias : Float) -> Unit {
  let args = m_constraint_set__center.borrow_args(8)
  args.set_i32(0, center_id)
  args.set_i32(1, first_id)
  args.set_i32(2, first_side)
  args.set_i32(3, first_margin)
  args.set_i32(4, second_id)
  args.set_i32(5, second_side)
  args.set_i32(6, second_margin)
  args.set_f32(7, bias)
  m_constraint_set__center.invoke_void(self.0, args)
  m_constraint_set__center.release_args()
}

let m_constraint_set__center_horizontally : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"centerHorizontally", b"(II)V", false)
/// Centers the view horizontally relative to toView's position.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#centerHorizontally(int,%20int)>
pub fn ConstraintSet::center_horizontally(self : ConstraintSet, view_id : Int, to_view : Int) -> Unit {
  let args = m_constraint_set__center_horizontally.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, to_view)
  m_constraint_set__center_horizontally.invoke_void(self.0, args)
  m_constraint_set__center_horizontally.release_args()
}

let m_constraint_set__center_horizontally_int_int_int_int_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"centerHorizontally", b"(IIIIIIIF)V", false)
/// Centers the widget horizontally to the left and right side on another widgets sides.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#centerHorizontally(int,%20int,%20int,%20int,%20int,%20int,%20int,%20float)>
pub fn ConstraintSet::center_horizontally_int_int_int_int_int_float(self : ConstraintSet, center_id : Int, left_id : Int, left_side : Int, left_margin : Int, right_id : Int, right_side : Int, right_margin : Int, bias : Float) -> Unit {
  let args = m_constraint_set__center_horizontally_int_int_int_int_int_float.borrow_args(8)
  args.set_i32(0, center_id)
  args.set_i32(1, left_id)
  args.set_i32(2, left_side)
  args.set_i32(3, left_margin)
  args.set_i32(4, right_id)
  args.set_i32(5, right_side)
  args.set_i32(6, right_margin)
  args.set_f32(7, bias)
  m_constraint_set__center_horizontally_int_int_int_int_int_float.invoke_void(self.0, args)
  m_constraint_set__center_horizontally_int_int_int_int_int_float.release_args()
}

let m_constraint_set__center_horizontally_rtl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"centerHorizontallyRtl", b"(II)V", false)
/// Centers the view horizontally relative to toView's position.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#centerHorizontallyRtl(int,%20int)>
pub fn ConstraintSet::center_horizontally_rtl(self : ConstraintSet, view_id : Int, to_view : Int) -> Unit {
  let args = m_constraint_set__center_horizontally_rtl.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, to_view)
  m_constraint_set__center_horizontally_rtl.invoke_void(self.0, args)
  m_constraint_set__center_horizontally_rtl.release_args()
}

let m_constraint_set__center_horizontally_rtl_int_int_int_int_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"centerHorizontallyRtl", b"(IIIIIIIF)V", false)
/// Centers the widgets horizontally to the left and right side on another widgets sides.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#centerHorizontallyRtl(int,%20int,%20int,%20int,%20int,%20int,%20int,%20float)>
pub fn ConstraintSet::center_horizontally_rtl_int_int_int_int_int_float(self : ConstraintSet, center_id : Int, start_id : Int, start_side : Int, start_margin : Int, end_id : Int, end_side : Int, end_margin : Int, bias : Float) -> Unit {
  let args = m_constraint_set__center_horizontally_rtl_int_int_int_int_int_float.borrow_args(8)
  args.set_i32(0, center_id)
  args.set_i32(1, start_id)
  args.set_i32(2, start_side)
  args.set_i32(3, start_margin)
  args.set_i32(4, end_id)
  args.set_i32(5, end_side)
  args.set_i32(6, end_margin)
  args.set_f32(7, bias)
  m_constraint_set__center_horizontally_rtl_int_int_int_int_int_float.invoke_void(self.0, args)
  m_constraint_set__center_horizontally_rtl_int_int_int_int_int_float.release_args()
}

let m_constraint_set__center_vertically : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"centerVertically", b"(II)V", false)
/// Centers the view vertically relative to toView's position.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#centerVertically(int,%20int)>
pub fn ConstraintSet::center_vertically(self : ConstraintSet, view_id : Int, to_view : Int) -> Unit {
  let args = m_constraint_set__center_vertically.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, to_view)
  m_constraint_set__center_vertically.invoke_void(self.0, args)
  m_constraint_set__center_vertically.release_args()
}

let m_constraint_set__center_vertically_int_int_int_int_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"centerVertically", b"(IIIIIIIF)V", false)
/// Centers the widgets vertically to the top and bottom side on another widgets sides.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#centerVertically(int,%20int,%20int,%20int,%20int,%20int,%20int,%20float)>
pub fn ConstraintSet::center_vertically_int_int_int_int_int_float(self : ConstraintSet, center_id : Int, top_id : Int, top_side : Int, top_margin : Int, bottom_id : Int, bottom_side : Int, bottom_margin : Int, bias : Float) -> Unit {
  let args = m_constraint_set__center_vertically_int_int_int_int_int_float.borrow_args(8)
  args.set_i32(0, center_id)
  args.set_i32(1, top_id)
  args.set_i32(2, top_side)
  args.set_i32(3, top_margin)
  args.set_i32(4, bottom_id)
  args.set_i32(5, bottom_side)
  args.set_i32(6, bottom_margin)
  args.set_f32(7, bias)
  m_constraint_set__center_vertically_int_int_int_int_int_float.invoke_void(self.0, args)
  m_constraint_set__center_vertically_int_int_int_int_int_float.release_args()
}

let m_constraint_set__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"clear", b"(I)V", false)
/// Remove all constraints from this view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#clear(int)>
pub fn ConstraintSet::clear(self : ConstraintSet, view_id : Int) -> Unit {
  m_constraint_set__clear.invoke_void_i32(self.0, view_id)
}

let m_constraint_set__clear_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"clear", b"(II)V", false)
/// Remove a constraint from this view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#clear(int,%20int)>
pub fn ConstraintSet::clear_int(self : ConstraintSet, view_id : Int, anchor : Int) -> Unit {
  let args = m_constraint_set__clear_int.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, anchor)
  m_constraint_set__clear_int.invoke_void(self.0, args)
  m_constraint_set__clear_int.release_args()
}

let m_constraint_set__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"clone", b"(Landroidx/constraintlayout/widget/ConstraintLayout;)V", false)
/// Copy the layout parameters of a ConstraintLayout.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#clone(androidx.constraintlayout.widget.ConstraintLayout)>
pub fn[T : IsConstraintLayout] ConstraintSet::clone(self : ConstraintSet, constraint_layout : T) -> Unit {
  m_constraint_set__clone.invoke_void_obj(self.0, constraint_layout.as_constraint_layout().as_jobject())
}

let m_constraint_set__clone_constraint_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"clone", b"(Landroidx/constraintlayout/widget/ConstraintSet;)V", false)
/// Copy the constraints from a layout.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#clone(androidx.constraintlayout.widget.ConstraintSet)>
pub fn[T : IsConstraintSet] ConstraintSet::clone_constraint_set(self : ConstraintSet, set : T) -> Unit {
  m_constraint_set__clone_constraint_set.invoke_void_obj(self.0, set.as_constraint_set().as_jobject())
}

let m_constraint_set__clone_constraints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"clone", b"(Landroidx/constraintlayout/widget/Constraints;)V", false)
/// Copy the layout parameters of a ConstraintLayout.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#clone(androidx.constraintlayout.widget.Constraints)>
pub fn[T : IsConstraints] ConstraintSet::clone_constraints(self : ConstraintSet, constraints : T) -> Unit {
  m_constraint_set__clone_constraints.invoke_void_obj(self.0, constraints.as_constraints().as_jobject())
}

let m_constraint_set__clone_context_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"clone", b"(Landroid/content/Context;I)V", false)
/// Copy the constraints from a layout.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#clone(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] ConstraintSet::clone_context_int(self : ConstraintSet, context : T, constraint_layout_id : Int) -> Unit {
  let args = m_constraint_set__clone_context_int.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, constraint_layout_id)
  m_constraint_set__clone_context_int.invoke_void(self.0, args)
  m_constraint_set__clone_context_int.release_args()
  @JniRuntime.keepalive(held0)
}

let m_constraint_set__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"connect", b"(IIII)V", false)
/// Create a constraint between two widgets.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#connect(int,%20int,%20int,%20int)>
pub fn ConstraintSet::connect(self : ConstraintSet, start_id : Int, start_side : Int, end_id : Int, end_side : Int) -> Unit {
  let args = m_constraint_set__connect.borrow_args(4)
  args.set_i32(0, start_id)
  args.set_i32(1, start_side)
  args.set_i32(2, end_id)
  args.set_i32(3, end_side)
  m_constraint_set__connect.invoke_void(self.0, args)
  m_constraint_set__connect.release_args()
}

let m_constraint_set__connect_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"connect", b"(IIIII)V", false)
/// Create a constraint between two widgets.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#connect(int,%20int,%20int,%20int,%20int)>
pub fn ConstraintSet::connect_int(self : ConstraintSet, start_id : Int, start_side : Int, end_id : Int, end_side : Int, margin : Int) -> Unit {
  let args = m_constraint_set__connect_int.borrow_args(5)
  args.set_i32(0, start_id)
  args.set_i32(1, start_side)
  args.set_i32(2, end_id)
  args.set_i32(3, end_side)
  args.set_i32(4, margin)
  m_constraint_set__connect_int.invoke_void(self.0, args)
  m_constraint_set__connect_int.release_args()
}

let m_constraint_set__constrain_circle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"constrainCircle", b"(IIIF)V", false)
/// Constrain the view on a circle constraint
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#constrainCircle(int,%20int,%20int,%20float)>
pub fn ConstraintSet::constrain_circle(self : ConstraintSet, view_id : Int, id : Int, radius : Int, angle : Float) -> Unit {
  let args = m_constraint_set__constrain_circle.borrow_args(4)
  args.set_i32(0, view_id)
  args.set_i32(1, id)
  args.set_i32(2, radius)
  args.set_f32(3, angle)
  m_constraint_set__constrain_circle.invoke_void(self.0, args)
  m_constraint_set__constrain_circle.release_args()
}

let m_constraint_set__constrain_default_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"constrainDefaultHeight", b"(II)V", false)
/// Sets how the height is calculated ether MATCH_CONSTRAINT_WRAP or MATCH_CONSTRAINT_SPREAD.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#constrainDefaultHeight(int,%20int)>
pub fn ConstraintSet::constrain_default_height(self : ConstraintSet, view_id : Int, height : Int) -> Unit {
  let args = m_constraint_set__constrain_default_height.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, height)
  m_constraint_set__constrain_default_height.invoke_void(self.0, args)
  m_constraint_set__constrain_default_height.release_args()
}

let m_constraint_set__constrain_default_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"constrainDefaultWidth", b"(II)V", false)
/// Sets how the width is calculated ether MATCH_CONSTRAINT_WRAP or MATCH_CONSTRAINT_SPREAD.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#constrainDefaultWidth(int,%20int)>
pub fn ConstraintSet::constrain_default_width(self : ConstraintSet, view_id : Int, width : Int) -> Unit {
  let args = m_constraint_set__constrain_default_width.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, width)
  m_constraint_set__constrain_default_width.invoke_void(self.0, args)
  m_constraint_set__constrain_default_width.release_args()
}

let m_constraint_set__constrain_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"constrainHeight", b"(II)V", false)
/// Sets the height of the view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#constrainHeight(int,%20int)>
pub fn ConstraintSet::constrain_height(self : ConstraintSet, view_id : Int, height : Int) -> Unit {
  let args = m_constraint_set__constrain_height.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, height)
  m_constraint_set__constrain_height.invoke_void(self.0, args)
  m_constraint_set__constrain_height.release_args()
}

let m_constraint_set__constrain_max_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"constrainMaxHeight", b"(II)V", false)
/// Sets the maximum height of the view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#constrainMaxHeight(int,%20int)>
pub fn ConstraintSet::constrain_max_height(self : ConstraintSet, view_id : Int, height : Int) -> Unit {
  let args = m_constraint_set__constrain_max_height.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, height)
  m_constraint_set__constrain_max_height.invoke_void(self.0, args)
  m_constraint_set__constrain_max_height.release_args()
}

let m_constraint_set__constrain_max_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"constrainMaxWidth", b"(II)V", false)
/// Sets the maximum width of the view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#constrainMaxWidth(int,%20int)>
pub fn ConstraintSet::constrain_max_width(self : ConstraintSet, view_id : Int, width : Int) -> Unit {
  let args = m_constraint_set__constrain_max_width.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, width)
  m_constraint_set__constrain_max_width.invoke_void(self.0, args)
  m_constraint_set__constrain_max_width.release_args()
}

let m_constraint_set__constrain_min_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"constrainMinHeight", b"(II)V", false)
/// Sets the height of the view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#constrainMinHeight(int,%20int)>
pub fn ConstraintSet::constrain_min_height(self : ConstraintSet, view_id : Int, height : Int) -> Unit {
  let args = m_constraint_set__constrain_min_height.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, height)
  m_constraint_set__constrain_min_height.invoke_void(self.0, args)
  m_constraint_set__constrain_min_height.release_args()
}

let m_constraint_set__constrain_min_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"constrainMinWidth", b"(II)V", false)
/// Sets the width of the view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#constrainMinWidth(int,%20int)>
pub fn ConstraintSet::constrain_min_width(self : ConstraintSet, view_id : Int, width : Int) -> Unit {
  let args = m_constraint_set__constrain_min_width.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, width)
  m_constraint_set__constrain_min_width.invoke_void(self.0, args)
  m_constraint_set__constrain_min_width.release_args()
}

let m_constraint_set__constrain_percent_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"constrainPercentHeight", b"(IF)V", false)
/// Sets the height of the view as a percentage of the parent.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#constrainPercentHeight(int,%20float)>
pub fn ConstraintSet::constrain_percent_height(self : ConstraintSet, view_id : Int, percent : Float) -> Unit {
  let args = m_constraint_set__constrain_percent_height.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_f32(1, percent)
  m_constraint_set__constrain_percent_height.invoke_void(self.0, args)
  m_constraint_set__constrain_percent_height.release_args()
}

let m_constraint_set__constrain_percent_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"constrainPercentWidth", b"(IF)V", false)
/// Sets the width of the view as a percentage of the parent.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#constrainPercentWidth(int,%20float)>
pub fn ConstraintSet::constrain_percent_width(self : ConstraintSet, view_id : Int, percent : Float) -> Unit {
  let args = m_constraint_set__constrain_percent_width.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_f32(1, percent)
  m_constraint_set__constrain_percent_width.invoke_void(self.0, args)
  m_constraint_set__constrain_percent_width.release_args()
}

let m_constraint_set__constrain_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"constrainWidth", b"(II)V", false)
/// Sets the width of the view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#constrainWidth(int,%20int)>
pub fn ConstraintSet::constrain_width(self : ConstraintSet, view_id : Int, width : Int) -> Unit {
  let args = m_constraint_set__constrain_width.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, width)
  m_constraint_set__constrain_width.invoke_void(self.0, args)
  m_constraint_set__constrain_width.release_args()
}

let m_constraint_set__constrained_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"constrainedHeight", b"(IZ)V", false)
/// Sets how the height is calculated ether MATCH_CONSTRAINT_WRAP or MATCH_CONSTRAINT_SPREAD.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#constrainedHeight(int,%20boolean)>
pub fn ConstraintSet::constrained_height(self : ConstraintSet, view_id : Int, constrained : Bool) -> Unit {
  let args = m_constraint_set__constrained_height.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_bool(1, constrained)
  m_constraint_set__constrained_height.invoke_void(self.0, args)
  m_constraint_set__constrained_height.release_args()
}

let m_constraint_set__constrained_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"constrainedWidth", b"(IZ)V", false)
/// Sets how the width is calculated ether MATCH_CONSTRAINT_WRAP or MATCH_CONSTRAINT_SPREAD.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#constrainedWidth(int,%20boolean)>
pub fn ConstraintSet::constrained_width(self : ConstraintSet, view_id : Int, constrained : Bool) -> Unit {
  let args = m_constraint_set__constrained_width.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_bool(1, constrained)
  m_constraint_set__constrained_width.invoke_void(self.0, args)
  m_constraint_set__constrained_width.release_args()
}

let m_constraint_set__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"create", b"(II)V", false)
/// Creates a ConstraintLayout virtual object.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#create(int,%20int)>
pub fn ConstraintSet::create(self : ConstraintSet, guideline_id : Int, orientation : Int) -> Unit {
  let args = m_constraint_set__create.borrow_args(2)
  args.set_i32(0, guideline_id)
  args.set_i32(1, orientation)
  m_constraint_set__create.invoke_void(self.0, args)
  m_constraint_set__create.release_args()
}

let m_constraint_set__create_barrier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"createBarrier", b"(III[I)V", false)
/// Creates a ConstraintLayout Barrier object.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#createBarrier(int,%20int,%20int,%20int[])>
pub fn ConstraintSet::create_barrier(self : ConstraintSet, id : Int, direction : Int, margin : Int, referenced : @JniRuntime.JIntArray) -> Unit {
  let args = m_constraint_set__create_barrier.borrow_args(4)
  args.set_i32(0, id)
  args.set_i32(1, direction)
  args.set_i32(2, margin)
  let held3 = referenced.as_jobject()
  args.set_obj(3, held3)
  m_constraint_set__create_barrier.invoke_void(self.0, args)
  m_constraint_set__create_barrier.release_args()
  @JniRuntime.keepalive(held3)
}

let m_constraint_set__create_horizontal_chain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"createHorizontalChain", b"(IIII[I[FI)V", false)
/// Spaces a set of widgets horizontally between the view startID and endId.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#createHorizontalChain(int,%20int,%20int,%20int,%20int[],%20float[],%20int)>
pub fn ConstraintSet::create_horizontal_chain(self : ConstraintSet, left_id : Int, left_side : Int, right_id : Int, right_side : Int, chain_ids : @JniRuntime.JIntArray, weights : @JniRuntime.JFloatArray, style : Int) -> Unit {
  let args = m_constraint_set__create_horizontal_chain.borrow_args(7)
  args.set_i32(0, left_id)
  args.set_i32(1, left_side)
  args.set_i32(2, right_id)
  args.set_i32(3, right_side)
  let held4 = chain_ids.as_jobject()
  args.set_obj(4, held4)
  let held5 = weights.as_jobject()
  args.set_obj(5, held5)
  args.set_i32(6, style)
  m_constraint_set__create_horizontal_chain.invoke_void(self.0, args)
  m_constraint_set__create_horizontal_chain.release_args()
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
}

let m_constraint_set__create_horizontal_chain_rtl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"createHorizontalChainRtl", b"(IIII[I[FI)V", false)
/// Spaces a set of widgets horizontal between the view startID and endId.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#createHorizontalChainRtl(int,%20int,%20int,%20int,%20int[],%20float[],%20int)>
pub fn ConstraintSet::create_horizontal_chain_rtl(self : ConstraintSet, start_id : Int, start_side : Int, end_id : Int, end_side : Int, chain_ids : @JniRuntime.JIntArray, weights : @JniRuntime.JFloatArray, style : Int) -> Unit {
  let args = m_constraint_set__create_horizontal_chain_rtl.borrow_args(7)
  args.set_i32(0, start_id)
  args.set_i32(1, start_side)
  args.set_i32(2, end_id)
  args.set_i32(3, end_side)
  let held4 = chain_ids.as_jobject()
  args.set_obj(4, held4)
  let held5 = weights.as_jobject()
  args.set_obj(5, held5)
  args.set_i32(6, style)
  m_constraint_set__create_horizontal_chain_rtl.invoke_void(self.0, args)
  m_constraint_set__create_horizontal_chain_rtl.release_args()
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
}

let m_constraint_set__create_vertical_chain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"createVerticalChain", b"(IIII[I[FI)V", false)
/// Spaces a set of widgets vertically between the view topId and bottomId.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#createVerticalChain(int,%20int,%20int,%20int,%20int[],%20float[],%20int)>
pub fn ConstraintSet::create_vertical_chain(self : ConstraintSet, top_id : Int, top_side : Int, bottom_id : Int, bottom_side : Int, chain_ids : @JniRuntime.JIntArray, weights : @JniRuntime.JFloatArray, style : Int) -> Unit {
  let args = m_constraint_set__create_vertical_chain.borrow_args(7)
  args.set_i32(0, top_id)
  args.set_i32(1, top_side)
  args.set_i32(2, bottom_id)
  args.set_i32(3, bottom_side)
  let held4 = chain_ids.as_jobject()
  args.set_obj(4, held4)
  let held5 = weights.as_jobject()
  args.set_obj(5, held5)
  args.set_i32(6, style)
  m_constraint_set__create_vertical_chain.invoke_void(self.0, args)
  m_constraint_set__create_vertical_chain.release_args()
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
}

let m_constraint_set__custom_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"getCustomAttributeSet", b"()Ljava/util/HashMap;", false)
/// signature: ()Ljava/util/HashMap<Ljava/lang/String;Landroidx/constraintlayout/widget/ConstraintAttribute;>;
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#getCustomAttributeSet()>
pub fn ConstraintSet::custom_attribute_set(self : ConstraintSet) -> @JavaUtil.HashMap[@JavaLang.JString, ConstraintAttribute]? {
  let value = m_constraint_set__custom_attribute_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.HashMap::from_jobject(obj))
  }
}

let m_constraint_set__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"dump", b"(Landroidx/constraintlayout/motion/widget/MotionScene;[I)V", false)
/// Dump the contents
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#dump(androidx.constraintlayout.motion.widget.MotionScene,%20int[])>
pub fn[T : @AndroidxConstraintlayoutMotionWidget.IsMotionScene] ConstraintSet::dump(self : ConstraintSet, scene : T, ids : @JniRuntime.JIntArray) -> Unit {
  let args = m_constraint_set__dump.borrow_args(2)
  let held0 = scene.as_motion_scene().as_jobject()
  args.set_obj(0, held0)
  let held1 = ids.as_jobject()
  args.set_obj(1, held1)
  m_constraint_set__dump.invoke_void(self.0, args)
  m_constraint_set__dump.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_constraint_set__get_apply_elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"getApplyElevation", b"(I)Z", false)
/// return with the constraint set will apply elevation for the specified view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#getApplyElevation(int)>
pub fn ConstraintSet::get_apply_elevation(self : ConstraintSet, view_id : Int) -> Bool {
  let value = m_constraint_set__get_apply_elevation.invoke_bool_i32(self.0, view_id)
  value
}

let m_constraint_set__get_constraint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"getConstraint", b"(I)Landroidx/constraintlayout/widget/ConstraintSet$Constraint;", false)
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#getConstraint(int)>
pub fn ConstraintSet::get_constraint(self : ConstraintSet, id : Int) -> ConstraintSet_Constraint? {
  let value = m_constraint_set__get_constraint.invoke_obj_i32(self.0, id)
  match value {
    None => None
    Some(obj) => Some(ConstraintSet_Constraint::from_jobject(obj))
  }
}

let m_constraint_set__get_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"getHeight", b"(I)I", false)
/// Get the height set in the view
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#getHeight(int)>
pub fn ConstraintSet::get_height(self : ConstraintSet, view_id : Int) -> Int {
  let value = m_constraint_set__get_height.invoke_i32_i32(self.0, view_id)
  value
}

let m_constraint_set__get_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"getParameters", b"(I)Landroidx/constraintlayout/widget/ConstraintSet$Constraint;", false)
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#getParameters(int)>
pub fn ConstraintSet::get_parameters(self : ConstraintSet, m_id : Int) -> ConstraintSet_Constraint? {
  let value = m_constraint_set__get_parameters.invoke_obj_i32(self.0, m_id)
  match value {
    None => None
    Some(obj) => Some(ConstraintSet_Constraint::from_jobject(obj))
  }
}

let m_constraint_set__get_referenced_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"getReferencedIds", b"(I)[I", false)
/// get the reference id's of a helper.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#getReferencedIds(int)>
pub fn ConstraintSet::get_referenced_ids(self : ConstraintSet, id : Int) -> @JniRuntime.JIntArray? {
  let value = m_constraint_set__get_referenced_ids.invoke_obj_i32(self.0, id)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

let m_constraint_set__get_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"getVisibility", b"(I)I", false)
/// Get the visibility flag set in this view
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#getVisibility(int)>
pub fn ConstraintSet::get_visibility(self : ConstraintSet, view_id : Int) -> Int {
  let value = m_constraint_set__get_visibility.invoke_i32_i32(self.0, view_id)
  value
}

let m_constraint_set__get_visibility_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"getVisibilityMode", b"(I)I", false)
/// ConstraintSet will not setVisibility.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#getVisibilityMode(int)>
pub fn ConstraintSet::get_visibility_mode(self : ConstraintSet, view_id : Int) -> Int {
  let value = m_constraint_set__get_visibility_mode.invoke_i32_i32(self.0, view_id)
  value
}

let m_constraint_set__get_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"getWidth", b"(I)I", false)
/// Get the width set in the view
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#getWidth(int)>
pub fn ConstraintSet::get_width(self : ConstraintSet, view_id : Int) -> Int {
  let value = m_constraint_set__get_width.invoke_i32_i32(self.0, view_id)
  value
}

let m_constraint_set__is_force_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"isForceId", b"()Z", false)
/// Enforce id are required for all ConstraintLayout children to use ConstraintSet.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#isForceId()>
pub fn ConstraintSet::is_force_id(self : ConstraintSet) -> Bool {
  let value = m_constraint_set__is_force_id.invoke_bool_0(self.0)
  value
}

let m_constraint_set__is_validate_on_parse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"isValidateOnParse", b"()Z", false)
/// If true perform validation checks when parsing ConstraintSets This will slow down parsing and should only be used for debugging
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#isValidateOnParse()>
pub fn ConstraintSet::is_validate_on_parse(self : ConstraintSet) -> Bool {
  let value = m_constraint_set__is_validate_on_parse.invoke_bool_0(self.0)
  value
}

let m_constraint_set__known_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"getKnownIds", b"()[I", false)
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#getKnownIds()>
pub fn ConstraintSet::known_ids(self : ConstraintSet) -> @JniRuntime.JIntArray? {
  let value = m_constraint_set__known_ids.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

let m_constraint_set__load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"load", b"(Landroid/content/Context;Lorg/xmlpull/v1/XmlPullParser;)V", false)
/// Load a constraint set from a constraintSet.xml file
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#load(android.content.Context,%20org.xmlpull.v1.XmlPullParser)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @OrgXmlpullV1.IsXmlPullParser] ConstraintSet::load(self : ConstraintSet, context : T0, parser : T1) -> Unit {
  let args = m_constraint_set__load.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  m_constraint_set__load.invoke_void(self.0, args)
  m_constraint_set__load.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_constraint_set__load_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"load", b"(Landroid/content/Context;I)V", false)
/// Load a constraint set from a constraintSet.xml file.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#load(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] ConstraintSet::load_int(self : ConstraintSet, context : T, resource_id : Int) -> Unit {
  let args = m_constraint_set__load_int.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resource_id)
  m_constraint_set__load_int.invoke_void(self.0, args)
  m_constraint_set__load_int.release_args()
  @JniRuntime.keepalive(held0)
}

let m_constraint_set__matches_labels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"matchesLabels", b"([Ljava/lang/String;)Z", false)
/// Test if the list of strings matches labels defined on this constraintSet
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#matchesLabels(java.lang.String[])>
pub fn ConstraintSet::matches_labels(self : ConstraintSet, types : @JniRuntime.JObjectArray[@JavaLang.JString]) -> Bool {
  let value = m_constraint_set__matches_labels.invoke_bool_obj(self.0, types.as_jobject())
  value
}

let m_constraint_set__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#ConstraintSet()>
pub fn ConstraintSet::new() -> ConstraintSet {
  let made = m_constraint_set__new.invoke_new_0()
  match made {
    Some(obj) => ConstraintSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConstraintSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_constraint_set__parse_color_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"parseColorAttributes", b"(Landroidx/constraintlayout/widget/ConstraintSet$Constraint;Ljava/lang/String;)V", false)
/// Parse color
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#parseColorAttributes(androidx.constraintlayout.widget.ConstraintSet.Constraint,%20java.lang.String)>
pub fn[T : IsConstraintSet_Constraint] ConstraintSet::parse_color_attributes(self : ConstraintSet, set : T, attributes : String) -> Unit {
  let args = m_constraint_set__parse_color_attributes.borrow_args(2)
  let held0 = set.as_constraint_set_constraint().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, attributes)
  m_constraint_set__parse_color_attributes.invoke_void(self.0, args)
  args.drop_locals()
  m_constraint_set__parse_color_attributes.release_args()
  @JniRuntime.keepalive(held0)
}

let m_constraint_set__parse_float_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"parseFloatAttributes", b"(Landroidx/constraintlayout/widget/ConstraintSet$Constraint;Ljava/lang/String;)V", false)
/// Parse floats
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#parseFloatAttributes(androidx.constraintlayout.widget.ConstraintSet.Constraint,%20java.lang.String)>
pub fn[T : IsConstraintSet_Constraint] ConstraintSet::parse_float_attributes(self : ConstraintSet, set : T, attributes : String) -> Unit {
  let args = m_constraint_set__parse_float_attributes.borrow_args(2)
  let held0 = set.as_constraint_set_constraint().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, attributes)
  m_constraint_set__parse_float_attributes.invoke_void(self.0, args)
  args.drop_locals()
  m_constraint_set__parse_float_attributes.release_args()
  @JniRuntime.keepalive(held0)
}

let m_constraint_set__parse_int_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"parseIntAttributes", b"(Landroidx/constraintlayout/widget/ConstraintSet$Constraint;Ljava/lang/String;)V", false)
/// Parse int
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#parseIntAttributes(androidx.constraintlayout.widget.ConstraintSet.Constraint,%20java.lang.String)>
pub fn[T : IsConstraintSet_Constraint] ConstraintSet::parse_int_attributes(self : ConstraintSet, set : T, attributes : String) -> Unit {
  let args = m_constraint_set__parse_int_attributes.borrow_args(2)
  let held0 = set.as_constraint_set_constraint().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, attributes)
  m_constraint_set__parse_int_attributes.invoke_void(self.0, args)
  args.drop_locals()
  m_constraint_set__parse_int_attributes.release_args()
  @JniRuntime.keepalive(held0)
}

let m_constraint_set__parse_string_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"parseStringAttributes", b"(Landroidx/constraintlayout/widget/ConstraintSet$Constraint;Ljava/lang/String;)V", false)
/// Parse string
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#parseStringAttributes(androidx.constraintlayout.widget.ConstraintSet.Constraint,%20java.lang.String)>
pub fn[T : IsConstraintSet_Constraint] ConstraintSet::parse_string_attributes(self : ConstraintSet, set : T, attributes : String) -> Unit {
  let args = m_constraint_set__parse_string_attributes.borrow_args(2)
  let held0 = set.as_constraint_set_constraint().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, attributes)
  m_constraint_set__parse_string_attributes.invoke_void(self.0, args)
  args.drop_locals()
  m_constraint_set__parse_string_attributes.release_args()
  @JniRuntime.keepalive(held0)
}

let m_constraint_set__read_fallback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"readFallback", b"(Landroidx/constraintlayout/widget/ConstraintLayout;)V", false)
/// This will copy Constraints from the ConstraintLayout if it does not have parameters
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#readFallback(androidx.constraintlayout.widget.ConstraintLayout)>
pub fn[T : IsConstraintLayout] ConstraintSet::read_fallback(self : ConstraintSet, constraint_layout : T) -> Unit {
  m_constraint_set__read_fallback.invoke_void_obj(self.0, constraint_layout.as_constraint_layout().as_jobject())
}

let m_constraint_set__read_fallback_constraint_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"readFallback", b"(Landroidx/constraintlayout/widget/ConstraintSet;)V", false)
/// This will copy Constraints from the ConstraintSet
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#readFallback(androidx.constraintlayout.widget.ConstraintSet)>
pub fn[T : IsConstraintSet] ConstraintSet::read_fallback_constraint_set(self : ConstraintSet, set : T) -> Unit {
  m_constraint_set__read_fallback_constraint_set.invoke_void_obj(self.0, set.as_constraint_set().as_jobject())
}

let m_constraint_set__remove_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"removeAttribute", b"(Ljava/lang/String;)V", false)
/// Remove the attribute
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#removeAttribute(java.lang.String)>
pub fn ConstraintSet::remove_attribute(self : ConstraintSet, attribute_name : String) -> Unit {
  let args = m_constraint_set__remove_attribute.borrow_args(1)
  args.set_string(0, attribute_name)
  m_constraint_set__remove_attribute.invoke_void(self.0, args)
  args.drop_locals()
  m_constraint_set__remove_attribute.release_args()
}

let m_constraint_set__remove_from_horizontal_chain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"removeFromHorizontalChain", b"(I)V", false)
/// Removes a view from a horizontal chain.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#removeFromHorizontalChain(int)>
pub fn ConstraintSet::remove_from_horizontal_chain(self : ConstraintSet, view_id : Int) -> Unit {
  m_constraint_set__remove_from_horizontal_chain.invoke_void_i32(self.0, view_id)
}

let m_constraint_set__remove_from_vertical_chain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"removeFromVerticalChain", b"(I)V", false)
/// Removes a view from a vertical chain.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#removeFromVerticalChain(int)>
pub fn ConstraintSet::remove_from_vertical_chain(self : ConstraintSet, view_id : Int) -> Unit {
  m_constraint_set__remove_from_vertical_chain.invoke_void_i32(self.0, view_id)
}

let m_constraint_set__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setAlpha", b"(IF)V", false)
/// Adjust the alpha of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setAlpha(int,%20float)>
pub fn ConstraintSet::set_alpha(self : ConstraintSet, view_id : Int, alpha : Float) -> Unit {
  let args = m_constraint_set__set_alpha.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_f32(1, alpha)
  m_constraint_set__set_alpha.invoke_void(self.0, args)
  m_constraint_set__set_alpha.release_args()
}

let m_constraint_set__set_apply_elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setApplyElevation", b"(IZ)V", false)
/// set if elevation will be applied to the view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setApplyElevation(int,%20boolean)>
pub fn ConstraintSet::set_apply_elevation(self : ConstraintSet, view_id : Int, apply : Bool) -> Unit {
  let args = m_constraint_set__set_apply_elevation.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_bool(1, apply)
  m_constraint_set__set_apply_elevation.invoke_void(self.0, args)
  m_constraint_set__set_apply_elevation.release_args()
}

let m_constraint_set__set_barrier_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setBarrierType", b"(II)V", false)
/// SEt tye type of barier
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setBarrierType(int,%20int)>
pub fn ConstraintSet::set_barrier_type(self : ConstraintSet, id : Int, type_ : Int) -> Unit {
  let args = m_constraint_set__set_barrier_type.borrow_args(2)
  args.set_i32(0, id)
  args.set_i32(1, type_)
  m_constraint_set__set_barrier_type.invoke_void(self.0, args)
  m_constraint_set__set_barrier_type.release_args()
}

let m_constraint_set__set_color_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setColorValue", b"(ILjava/lang/String;I)V", false)
/// Set the value of an attribute of type color
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setColorValue(int,%20java.lang.String,%20int)>
pub fn ConstraintSet::set_color_value(self : ConstraintSet, view_id : Int, attribute_name : String, value : Int) -> Unit {
  let args = m_constraint_set__set_color_value.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, attribute_name)
  args.set_i32(2, value)
  m_constraint_set__set_color_value.invoke_void(self.0, args)
  args.drop_locals()
  m_constraint_set__set_color_value.release_args()
}

let m_constraint_set__set_dimension_ratio : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setDimensionRatio", b"(ILjava/lang/String;)V", false)
/// Constrains the views aspect ratio.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setDimensionRatio(int,%20java.lang.String)>
pub fn ConstraintSet::set_dimension_ratio(self : ConstraintSet, view_id : Int, ratio : String) -> Unit {
  let args = m_constraint_set__set_dimension_ratio.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_string(1, ratio)
  m_constraint_set__set_dimension_ratio.invoke_void(self.0, args)
  args.drop_locals()
  m_constraint_set__set_dimension_ratio.release_args()
}

let m_constraint_set__set_editor_absolute_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setEditorAbsoluteX", b"(II)V", false)
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setEditorAbsoluteX(int,%20int)>
pub fn ConstraintSet::set_editor_absolute_x(self : ConstraintSet, view_id : Int, position : Int) -> Unit {
  let args = m_constraint_set__set_editor_absolute_x.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, position)
  m_constraint_set__set_editor_absolute_x.invoke_void(self.0, args)
  m_constraint_set__set_editor_absolute_x.release_args()
}

let m_constraint_set__set_editor_absolute_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setEditorAbsoluteY", b"(II)V", false)
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setEditorAbsoluteY(int,%20int)>
pub fn ConstraintSet::set_editor_absolute_y(self : ConstraintSet, view_id : Int, position : Int) -> Unit {
  let args = m_constraint_set__set_editor_absolute_y.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, position)
  m_constraint_set__set_editor_absolute_y.invoke_void(self.0, args)
  m_constraint_set__set_editor_absolute_y.release_args()
}

let m_constraint_set__set_elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setElevation", b"(IF)V", false)
/// Adjust the elevation of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setElevation(int,%20float)>
pub fn ConstraintSet::set_elevation(self : ConstraintSet, view_id : Int, elevation : Float) -> Unit {
  let args = m_constraint_set__set_elevation.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_f32(1, elevation)
  m_constraint_set__set_elevation.invoke_void(self.0, args)
  m_constraint_set__set_elevation.release_args()
}

let m_constraint_set__set_float_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setFloatValue", b"(ILjava/lang/String;F)V", false)
/// Set the value of an attribute of type float
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setFloatValue(int,%20java.lang.String,%20float)>
pub fn ConstraintSet::set_float_value(self : ConstraintSet, view_id : Int, attribute_name : String, value : Float) -> Unit {
  let args = m_constraint_set__set_float_value.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, attribute_name)
  args.set_f32(2, value)
  m_constraint_set__set_float_value.invoke_void(self.0, args)
  args.drop_locals()
  m_constraint_set__set_float_value.release_args()
}

let m_constraint_set__set_force_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setForceId", b"(Z)V", false)
/// Enforce id are required for all ConstraintLayout children to use ConstraintSet.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setForceId(boolean)>
pub fn ConstraintSet::set_force_id(self : ConstraintSet, force_id : Bool) -> Unit {
  m_constraint_set__set_force_id.invoke_void_bool(self.0, force_id)
}

let m_constraint_set__set_gone_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setGoneMargin", b"(III)V", false)
/// Sets the gone margin.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setGoneMargin(int,%20int,%20int)>
pub fn ConstraintSet::set_gone_margin(self : ConstraintSet, view_id : Int, anchor : Int, value : Int) -> Unit {
  let args = m_constraint_set__set_gone_margin.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_i32(1, anchor)
  args.set_i32(2, value)
  m_constraint_set__set_gone_margin.invoke_void(self.0, args)
  m_constraint_set__set_gone_margin.release_args()
}

let m_constraint_set__set_guideline_begin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setGuidelineBegin", b"(II)V", false)
/// Set the guideline's distance form the top or left edge.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setGuidelineBegin(int,%20int)>
pub fn ConstraintSet::set_guideline_begin(self : ConstraintSet, guideline_id : Int, margin : Int) -> Unit {
  let args = m_constraint_set__set_guideline_begin.borrow_args(2)
  args.set_i32(0, guideline_id)
  args.set_i32(1, margin)
  m_constraint_set__set_guideline_begin.invoke_void(self.0, args)
  m_constraint_set__set_guideline_begin.release_args()
}

let m_constraint_set__set_guideline_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setGuidelineEnd", b"(II)V", false)
/// Set a guideline's distance to end.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setGuidelineEnd(int,%20int)>
pub fn ConstraintSet::set_guideline_end(self : ConstraintSet, guideline_id : Int, margin : Int) -> Unit {
  let args = m_constraint_set__set_guideline_end.borrow_args(2)
  args.set_i32(0, guideline_id)
  args.set_i32(1, margin)
  m_constraint_set__set_guideline_end.invoke_void(self.0, args)
  m_constraint_set__set_guideline_end.release_args()
}

let m_constraint_set__set_guideline_percent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setGuidelinePercent", b"(IF)V", false)
/// Set a Guideline's percent.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setGuidelinePercent(int,%20float)>
pub fn ConstraintSet::set_guideline_percent(self : ConstraintSet, guideline_id : Int, ratio : Float) -> Unit {
  let args = m_constraint_set__set_guideline_percent.borrow_args(2)
  args.set_i32(0, guideline_id)
  args.set_f32(1, ratio)
  m_constraint_set__set_guideline_percent.invoke_void(self.0, args)
  m_constraint_set__set_guideline_percent.release_args()
}

let m_constraint_set__set_horizontal_bias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setHorizontalBias", b"(IF)V", false)
/// Adjust the horizontal bias of the view (used with views constrained on left and right).
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setHorizontalBias(int,%20float)>
pub fn ConstraintSet::set_horizontal_bias(self : ConstraintSet, view_id : Int, bias : Float) -> Unit {
  let args = m_constraint_set__set_horizontal_bias.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_f32(1, bias)
  m_constraint_set__set_horizontal_bias.invoke_void(self.0, args)
  m_constraint_set__set_horizontal_bias.release_args()
}

let m_constraint_set__set_horizontal_chain_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setHorizontalChainStyle", b"(II)V", false)
/// How the elements of the horizontal chain will be positioned.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setHorizontalChainStyle(int,%20int)>
pub fn ConstraintSet::set_horizontal_chain_style(self : ConstraintSet, view_id : Int, chain_style : Int) -> Unit {
  let args = m_constraint_set__set_horizontal_chain_style.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, chain_style)
  m_constraint_set__set_horizontal_chain_style.invoke_void(self.0, args)
  m_constraint_set__set_horizontal_chain_style.release_args()
}

let m_constraint_set__set_horizontal_weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setHorizontalWeight", b"(IF)V", false)
/// The child's weight that we can use to distribute the available horizontal space in a chain, if the dimension behaviour is set to MATCH_CONSTRAINT
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setHorizontalWeight(int,%20float)>
pub fn ConstraintSet::set_horizontal_weight(self : ConstraintSet, view_id : Int, weight : Float) -> Unit {
  let args = m_constraint_set__set_horizontal_weight.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_f32(1, weight)
  m_constraint_set__set_horizontal_weight.invoke_void(self.0, args)
  m_constraint_set__set_horizontal_weight.release_args()
}

let m_constraint_set__set_int_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setIntValue", b"(ILjava/lang/String;I)V", false)
/// Set the value of an attribute of type int
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setIntValue(int,%20java.lang.String,%20int)>
pub fn ConstraintSet::set_int_value(self : ConstraintSet, view_id : Int, attribute_name : String, value : Int) -> Unit {
  let args = m_constraint_set__set_int_value.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, attribute_name)
  args.set_i32(2, value)
  m_constraint_set__set_int_value.invoke_void(self.0, args)
  args.drop_locals()
  m_constraint_set__set_int_value.release_args()
}

let m_constraint_set__set_layout_wrap_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setLayoutWrapBehavior", b"(II)V", false)
/// Sets the wrap behavior of the widget in the parent's wrap computation
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setLayoutWrapBehavior(int,%20int)>
pub fn ConstraintSet::set_layout_wrap_behavior(self : ConstraintSet, view_id : Int, behavior : Int) -> Unit {
  let args = m_constraint_set__set_layout_wrap_behavior.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, behavior)
  m_constraint_set__set_layout_wrap_behavior.invoke_void(self.0, args)
  m_constraint_set__set_layout_wrap_behavior.release_args()
}

let m_constraint_set__set_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setMargin", b"(III)V", false)
/// Sets the margin.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setMargin(int,%20int,%20int)>
pub fn ConstraintSet::set_margin(self : ConstraintSet, view_id : Int, anchor : Int, value : Int) -> Unit {
  let args = m_constraint_set__set_margin.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_i32(1, anchor)
  args.set_i32(2, value)
  m_constraint_set__set_margin.invoke_void(self.0, args)
  m_constraint_set__set_margin.release_args()
}

let m_constraint_set__set_referenced_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setReferencedIds", b"(I[I)V", false)
/// sets the reference id's of a barrier.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setReferencedIds(int,%20int[])>
pub fn ConstraintSet::set_referenced_ids(self : ConstraintSet, id : Int, referenced : @JniRuntime.JIntArray) -> Unit {
  let args = m_constraint_set__set_referenced_ids.borrow_args(2)
  args.set_i32(0, id)
  let held1 = referenced.as_jobject()
  args.set_obj(1, held1)
  m_constraint_set__set_referenced_ids.invoke_void(self.0, args)
  m_constraint_set__set_referenced_ids.release_args()
  @JniRuntime.keepalive(held1)
}

let m_constraint_set__set_rotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setRotation", b"(IF)V", false)
/// Adjust the post-layout rotation about the Z axis of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setRotation(int,%20float)>
pub fn ConstraintSet::set_rotation(self : ConstraintSet, view_id : Int, rotation : Float) -> Unit {
  let args = m_constraint_set__set_rotation.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_f32(1, rotation)
  m_constraint_set__set_rotation.invoke_void(self.0, args)
  m_constraint_set__set_rotation.release_args()
}

let m_constraint_set__set_rotation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setRotationX", b"(IF)V", false)
/// Adjust the post-layout rotation about the X axis of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setRotationX(int,%20float)>
pub fn ConstraintSet::set_rotation_x(self : ConstraintSet, view_id : Int, rotation_x : Float) -> Unit {
  let args = m_constraint_set__set_rotation_x.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_f32(1, rotation_x)
  m_constraint_set__set_rotation_x.invoke_void(self.0, args)
  m_constraint_set__set_rotation_x.release_args()
}

let m_constraint_set__set_rotation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setRotationY", b"(IF)V", false)
/// Adjust the post-layout rotation about the Y axis of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setRotationY(int,%20float)>
pub fn ConstraintSet::set_rotation_y(self : ConstraintSet, view_id : Int, rotation_y : Float) -> Unit {
  let args = m_constraint_set__set_rotation_y.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_f32(1, rotation_y)
  m_constraint_set__set_rotation_y.invoke_void(self.0, args)
  m_constraint_set__set_rotation_y.release_args()
}

let m_constraint_set__set_scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setScaleX", b"(IF)V", false)
/// Adjust the post-layout scale in X of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setScaleX(int,%20float)>
pub fn ConstraintSet::set_scale_x(self : ConstraintSet, view_id : Int, scale_x : Float) -> Unit {
  let args = m_constraint_set__set_scale_x.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_f32(1, scale_x)
  m_constraint_set__set_scale_x.invoke_void(self.0, args)
  m_constraint_set__set_scale_x.release_args()
}

let m_constraint_set__set_scale_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setScaleY", b"(IF)V", false)
/// Adjust the post-layout scale in Y of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setScaleY(int,%20float)>
pub fn ConstraintSet::set_scale_y(self : ConstraintSet, view_id : Int, scale_y : Float) -> Unit {
  let args = m_constraint_set__set_scale_y.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_f32(1, scale_y)
  m_constraint_set__set_scale_y.invoke_void(self.0, args)
  m_constraint_set__set_scale_y.release_args()
}

let m_constraint_set__set_state_labels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setStateLabels", b"(Ljava/lang/String;)V", false)
/// Set the types associated with this ConstraintSet The types mechanism allows you to tag the constraint set with a series of string to define properties of a ConstraintSet
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setStateLabels(java.lang.String)>
pub fn ConstraintSet::set_state_labels(self : ConstraintSet, types : String) -> Unit {
  let args = m_constraint_set__set_state_labels.borrow_args(1)
  args.set_string(0, types)
  m_constraint_set__set_state_labels.invoke_void(self.0, args)
  args.drop_locals()
  m_constraint_set__set_state_labels.release_args()
}

let m_constraint_set__set_state_labels_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setStateLabelsList", b"([Ljava/lang/String;)V", false)
/// Set the types associated with this ConstraintSet The types mechanism allows you to tag the constraint set with a series of string to define properties of a ConstraintSet
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setStateLabelsList(java.lang.String[])>
pub fn ConstraintSet::set_state_labels_list(self : ConstraintSet, types : @JniRuntime.JObjectArray[@JavaLang.JString]) -> Unit {
  m_constraint_set__set_state_labels_list.invoke_void_obj(self.0, types.as_jobject())
}

let m_constraint_set__set_string_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setStringValue", b"(ILjava/lang/String;Ljava/lang/String;)V", false)
/// Set the value of an attribute of type string
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setStringValue(int,%20java.lang.String,%20java.lang.String)>
pub fn ConstraintSet::set_string_value(self : ConstraintSet, view_id : Int, attribute_name : String, value : String) -> Unit {
  let args = m_constraint_set__set_string_value.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, attribute_name)
  args.set_string(2, value)
  m_constraint_set__set_string_value.invoke_void(self.0, args)
  args.drop_locals()
  m_constraint_set__set_string_value.release_args()
}

let m_constraint_set__set_transform_pivot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setTransformPivot", b"(IFF)V", false)
/// Set X,Y location of the pivot point around which the view will rotate and scale.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setTransformPivot(int,%20float,%20float)>
pub fn ConstraintSet::set_transform_pivot(self : ConstraintSet, view_id : Int, transform_pivot_x : Float, transform_pivot_y : Float) -> Unit {
  let args = m_constraint_set__set_transform_pivot.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_f32(1, transform_pivot_x)
  args.set_f32(2, transform_pivot_y)
  m_constraint_set__set_transform_pivot.invoke_void(self.0, args)
  m_constraint_set__set_transform_pivot.release_args()
}

let m_constraint_set__set_transform_pivot_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setTransformPivotX", b"(IF)V", false)
/// Set X location of the pivot point around which the view will rotate and scale.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setTransformPivotX(int,%20float)>
pub fn ConstraintSet::set_transform_pivot_x(self : ConstraintSet, view_id : Int, transform_pivot_x : Float) -> Unit {
  let args = m_constraint_set__set_transform_pivot_x.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_f32(1, transform_pivot_x)
  m_constraint_set__set_transform_pivot_x.invoke_void(self.0, args)
  m_constraint_set__set_transform_pivot_x.release_args()
}

let m_constraint_set__set_transform_pivot_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setTransformPivotY", b"(IF)V", false)
/// Set Y location of the pivot point around which the view will rotate and scale.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setTransformPivotY(int,%20float)>
pub fn ConstraintSet::set_transform_pivot_y(self : ConstraintSet, view_id : Int, transform_pivot_y : Float) -> Unit {
  let args = m_constraint_set__set_transform_pivot_y.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_f32(1, transform_pivot_y)
  m_constraint_set__set_transform_pivot_y.invoke_void(self.0, args)
  m_constraint_set__set_transform_pivot_y.release_args()
}

let m_constraint_set__set_translation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setTranslation", b"(IFF)V", false)
/// Adjust the post-layout translation of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setTranslation(int,%20float,%20float)>
pub fn ConstraintSet::set_translation(self : ConstraintSet, view_id : Int, translation_x : Float, translation_y : Float) -> Unit {
  let args = m_constraint_set__set_translation.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_f32(1, translation_x)
  args.set_f32(2, translation_y)
  m_constraint_set__set_translation.invoke_void(self.0, args)
  m_constraint_set__set_translation.release_args()
}

let m_constraint_set__set_translation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setTranslationX", b"(IF)V", false)
/// Adjust the post-layout X translation of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setTranslationX(int,%20float)>
pub fn ConstraintSet::set_translation_x(self : ConstraintSet, view_id : Int, translation_x : Float) -> Unit {
  let args = m_constraint_set__set_translation_x.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_f32(1, translation_x)
  m_constraint_set__set_translation_x.invoke_void(self.0, args)
  m_constraint_set__set_translation_x.release_args()
}

let m_constraint_set__set_translation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setTranslationY", b"(IF)V", false)
/// Adjust the post-layout Y translation of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setTranslationY(int,%20float)>
pub fn ConstraintSet::set_translation_y(self : ConstraintSet, view_id : Int, translation_y : Float) -> Unit {
  let args = m_constraint_set__set_translation_y.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_f32(1, translation_y)
  m_constraint_set__set_translation_y.invoke_void(self.0, args)
  m_constraint_set__set_translation_y.release_args()
}

let m_constraint_set__set_translation_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setTranslationZ", b"(IF)V", false)
/// Adjust the translation in Z of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setTranslationZ(int,%20float)>
pub fn ConstraintSet::set_translation_z(self : ConstraintSet, view_id : Int, translation_z : Float) -> Unit {
  let args = m_constraint_set__set_translation_z.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_f32(1, translation_z)
  m_constraint_set__set_translation_z.invoke_void(self.0, args)
  m_constraint_set__set_translation_z.release_args()
}

let m_constraint_set__set_validate_on_parse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setValidateOnParse", b"(Z)V", false)
/// If true perform validation checks when parsing ConstraintSets This will slow down parsing and should only be used for debugging
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setValidateOnParse(boolean)>
pub fn ConstraintSet::set_validate_on_parse(self : ConstraintSet, validate : Bool) -> Unit {
  m_constraint_set__set_validate_on_parse.invoke_void_bool(self.0, validate)
}

let m_constraint_set__set_vertical_bias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setVerticalBias", b"(IF)V", false)
/// Adjust the vertical bias of the view (used with views constrained on left and right).
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setVerticalBias(int,%20float)>
pub fn ConstraintSet::set_vertical_bias(self : ConstraintSet, view_id : Int, bias : Float) -> Unit {
  let args = m_constraint_set__set_vertical_bias.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_f32(1, bias)
  m_constraint_set__set_vertical_bias.invoke_void(self.0, args)
  m_constraint_set__set_vertical_bias.release_args()
}

let m_constraint_set__set_vertical_chain_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setVerticalChainStyle", b"(II)V", false)
/// How the elements of the vertical chain will be positioned.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setVerticalChainStyle(int,%20int)>
pub fn ConstraintSet::set_vertical_chain_style(self : ConstraintSet, view_id : Int, chain_style : Int) -> Unit {
  let args = m_constraint_set__set_vertical_chain_style.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, chain_style)
  m_constraint_set__set_vertical_chain_style.invoke_void(self.0, args)
  m_constraint_set__set_vertical_chain_style.release_args()
}

let m_constraint_set__set_vertical_weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setVerticalWeight", b"(IF)V", false)
/// The child's weight that we can use to distribute the available vertical space in a chain, if the dimension behaviour is set to MATCH_CONSTRAINT
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setVerticalWeight(int,%20float)>
pub fn ConstraintSet::set_vertical_weight(self : ConstraintSet, view_id : Int, weight : Float) -> Unit {
  let args = m_constraint_set__set_vertical_weight.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_f32(1, weight)
  m_constraint_set__set_vertical_weight.invoke_void(self.0, args)
  m_constraint_set__set_vertical_weight.release_args()
}

let m_constraint_set__set_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setVisibility", b"(II)V", false)
/// Adjust the visibility of a view.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setVisibility(int,%20int)>
pub fn ConstraintSet::set_visibility(self : ConstraintSet, view_id : Int, visibility : Int) -> Unit {
  let args = m_constraint_set__set_visibility.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, visibility)
  m_constraint_set__set_visibility.invoke_void(self.0, args)
  m_constraint_set__set_visibility.release_args()
}

let m_constraint_set__set_visibility_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"setVisibilityMode", b"(II)V", false)
/// ConstraintSet will not setVisibility.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#setVisibilityMode(int,%20int)>
pub fn ConstraintSet::set_visibility_mode(self : ConstraintSet, view_id : Int, visibility_mode : Int) -> Unit {
  let args = m_constraint_set__set_visibility_mode.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, visibility_mode)
  m_constraint_set__set_visibility_mode.invoke_void(self.0, args)
  m_constraint_set__set_visibility_mode.release_args()
}

let m_constraint_set__state_labels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"getStateLabels", b"()[Ljava/lang/String;", false)
/// Get the types associated with this ConstraintSet The types mechanism allows you to tag the constraint set with a series of string to define properties of a ConstraintSet
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#getStateLabels()>
pub fn ConstraintSet::state_labels(self : ConstraintSet) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_constraint_set__state_labels.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_constraint_set__write_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintSet", b"writeState", b"(Ljava/io/Writer;Landroidx/constraintlayout/widget/ConstraintLayout;I)V", false)
/// Write the state to a Writer
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet#writeState(java.io.Writer,%20androidx.constraintlayout.widget.ConstraintLayout,%20int)>
pub fn[T0 : @JavaIo.IsWriter, T1 : IsConstraintLayout] ConstraintSet::write_state(self : ConstraintSet, writer : T0, layout : T1, flags : Int) -> Unit raise @JniRuntime.JniError {
  let args = m_constraint_set__write_state.borrow_args(3)
  let held0 = writer.as_writer().as_jobject()
  args.set_obj(0, held0)
  let held1 = layout.as_constraint_layout().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  m_constraint_set__write_state.invoke_void(self.0, args)
  m_constraint_set__write_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

pub fn[T : @JniRuntime.JavaObject] ConstraintSet::cast(obj : T) -> ConstraintSet? {
  @JniRuntime.cast(obj.as_jobject())
}

