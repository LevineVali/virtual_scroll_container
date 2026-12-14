VirtualScrollContainer (Godot 4 Add-on)


A virtual scroll and layout container for Godot 4 with culling/virtualization, flexible grid and axis layout, mouse/touch drag scrolling, inertia, and a tiled parallax background.


Feature List
	- Virtualization & Culling: Adds items inside the visible area to the scene tree and removes items outside it to keep large lists and grids performant.
	- Unified Layout & Axis Control: Controls both item arrangement and allowed scroll axes via VERTICAL, HORIZONTAL, and GRID through grid_type.
	- Flexible Grid Sizing: Supports FIXED_COLUMNS, FIXED_ROWS, and AUTO, plus optional uniform cell sizes per column and row.
	- Spacing & Size: Supports overridden or automatic item sizes as well as separate controls for item spacing, inner container padding, item margin, and scroll bounds.
	- Mouse & Touch Input: Supports dragging via mouse, mouse wheel, and touch including dead zones and configurable scroll bounds.
	- Inertia: Provides optional momentum scrolling with configurable friction and release timing.
	- Tiled Parallax Background: Draws a tiled background texture when needed with configurable offset, spacing, scale, scroll factor, and parallax depth.
	- Inspector: An EditorInspectorPlugin conditionally hides unused properties based on the current configuration.
	- Runtime API: Adding and removing Control items at runtime is supported via add_item() and remove_item().


Inspector Properties
	- Layout:
		- grid_type: Sets the layout arrangement and allowed scroll axis (VERTICAL, HORIZONTAL, GRID).
	- Grid:
		- grid_dimension_mode: For GRID, determines whether columns or rows are fixed or calculated automatically from the item count (FIXED_COLUMNS, FIXED_ROWS, AUTO).
		- columns: Number of columns when using FIXED_COLUMNS (minimum 1).
		- rows: Number of rows when using FIXED_ROWS (minimum 1).
		- uniform_grid_cells: Sizes cells uniformly per column and row based on the largest cell in each column or row.
	- Items & Spacing:
		- override_item_size: Sets whether item sizes are overridden by item_size.
		- item_size: Overrides individual item sizes or acts as a fallback.
		- item_spacing: Spacing between adjacent cells (x = horizontal, y = vertical).
		- padding: Inner padding between container edges and content (x = left, y = top, z = right, w = bottom).
		- margin: Outer margin around each item within its cell (x = left, y = top, z = right, w = bottom).
	- Culling:
		- cull_margin: Expands the visibility bounds based on the container's size (x = left and right, y = top and bottom).
	- Scrolling & Drag:
		- scroll_factor: Multiplier for scroll speed (1.0 = 1 px scroll offset per 1 px pointer movement).
		- mouse_wheel_multiplier: Scales scroll_factor per mouse wheel step.
		- drag_dead_zone: Minimum distance in pixels from the start point before mouse drag begins scrolling.
		- touch_drag_dead_zone: Minimum distance in pixels from the start point before touch drag begins scrolling.
		- clamp_scroll: Clamps the scroll position to calculated min/max bounds.
		- scroll_margin: Extra margin applied to the scroll bounds (x = left, y = top, z = right, w = bottom).
		- inertia_enabled: Enables momentum scrolling after releasing mouse or touch.
		- scroll_friction: Damping rate controlling how quickly scroll velocity slows down over time.
		- inertia_release_window: Maximum time in seconds after the last movement during which inertia is kept on release.
	- Background:
		- background_texture: Background texture.
		- background_tint: Color tint of the background texture.
		- background_offset: Base offset of the background texture in pixels.
		- background_margin: Spacing between background instances (x = left, y = top, z = right, w = bottom).
		- background_scale: Base scale of the background texture.
		- background_scroll_factor: Factor by which scroll_pos affects background movement (1.0 = 1:1 with scroll_pos).
		- background_depth: Parallax depth in percent (100% = factor 1.0). Uniformly scales background_scale, background_margin, and background_scroll_factor.


Installation & Setup

   1. Download the add-on.
   2. In Godot, open Project -> Project Settings -> Plugins and enable the plugin.
   3. Add a VirtualScrollContainer node to your scene and place your Control items as children or add them at runtime via add_item().
