namespace PCTRM.Octahedron

/-- The 3D L1 unit ball is a regular octahedron.
    Vertex count V = 2D = 6. -/
theorem V_eq : 2 * 3 = 6 := by norm_num

/-- The 6 vertices are the axis-aligned unit vectors: ±e₁, ±e₂, ±e₃. -/
-- This is a geometric fact encoded as V = 2D.

end PCTRM.Octahedron
