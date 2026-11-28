---@meta

---@class Vector
---@field x number
---@field y number
---@overload fun(x?: number, y?: number): Vector
local Vector = {}

---@param angle number Angle of the vector in radians.
---@param radius number? Length of the vector (optional, default = 1).
---@return Vector
---Create a new vector from polar coordinates. The `angle` is measured against
---the vector (1,0), i.e., the x axis.
function Vector.fromPolar(angle, radius) end

---@param len_min? number Minimum length of the vector (optional, default = 1).
---@param len_max? number Maximum length of the vector (optional, default = `len_min`).
---@return Vector # A vector pointing in a random direction with a random length between `len_min` and `len_max`.
---Sample a vector with random direction and (optional) length.
function Vector.randomDirection(len_min, len_max) end

---@param v any The variable to test.
---@return boolean # `true` if `v` is a vector, `false` otherwise.
---Test whether a variable is a vector.
function Vector.isvector(v) end

---@return Vector # Copy of the vector.
---Copy a vector. Assigning a vector to a variable will create a reference, so
---when modifying the vector referenced by the new variable would also change
---the old one.
function Vector:clone() end

---@return number, number # The coordinates `x, y`.
---Extract coordinates.
function Vector:unpack() end

---@param other Vector The second source vector.
---@return Vector # Vector whose components are products of the source vectors.
---Multiplies vectors coordinate wise, i.e. `result = vector(a.x * b.x, a.y *
---b.y)`.
---
---Does not change either argument vectors, but creates a new one.
function Vector:permul(other) end

---@return number # Length of the vector.
---Get length of the vector, i.e. `math.sqrt(vec.x * vec.x + vec.y * vec.y)`.
function Vector:len() end

---@return Vector # The vector in polar coordinates (angle, radius).
---Convert the vector to polar coordinates, i.e., the angle and the radius /
---length.
function Vector:toPolar() end

---@return number # Squared length of the vector.
---Get squared length of the vector, i.e. `vec.x * vec.x + vec.y * vec.y`.
function Vector:len2() end

---@param other Vector Other vector to measure the distance to.
---@return number # The distance of the vectors.
---Get distance of two vectors. The same as `(a - b):len()`.
function Vector:dist(other) end

---@param other Vector Other vector to measure the distance to.
---@return number # The squared distance of the vectors.
---Get squared distance of two vectors. The same as `(a - b):len2()`.
function Vector:dist2(other) end

---@return Vector # Vector with same direction as the input vector, but length 1.
---Get normalized vector: a vector with the same direction as the input vector,
---but with length 1.
---
---Does not change the input vector, but creates a new vector.
function Vector:normalized() end

---@return Vector # Itself – the normalized vector
---Normalize a vector, i.e. make the vector to have length 1. Great to use on
---intermediate results.
function Vector:normalizeInplace() end

---@param angle number Rotation angle in radians.
---@return Vector # The rotated vector
---Get a vector with same length, but rotated by angle.
---
---Does not change the input vector, but creates a new vector.
function Vector:rotated(angle) end

---@param angle number Rotation angle in radians.
---@return Vector # Itself – the rotated vector
---Rotate a vector in-place. Great to use on intermediate results.
function Vector:rotateInplace(angle) end

---@return Vector # A vector perpendicular to the input vector
---Quick rotation by 90°. Creates a new vector. The same (but faster) as
---`vec:rotate(math.pi / 2)`.
function Vector:perpendicular() end

---@param v Vector The vector to project on.
---@return Vector # The projected vector.
---Project vector onto another vector.
function Vector:projectOn(v) end

---@param v Vector The vector to mirror on.
---@return Vector # The mirrored vector.
---Mirrors vector on the axis defined by the other vector.
function Vector:mirrorOn(v) end

---@param other Vector Vector to compute the cross product with.
---@return number # Cross product of both vectors.
---Get cross product of two vectors. Equals the area of the parallelogram
---spanned by both vectors.
function Vector:cross(other) end

---@param other Vector? Vector to measure the angle to (optional).
---@return number # Angle in radians.
---Measures the angle between two vectors. If `other` is omitted it defaults to
---the vector (0,0), i.e. the function returns the angle to the coordinate
---system.
function Vector:angleTo(other) end

---@param max_length number Maximum allowed length of the vector.
---@return Vector # A trimmed vector.
---Trim the vector to `max_length`, i.e. return a vector that points in the same
---direction as the source vector, but has a magnitude smaller or equal to
---`max_length`.
---
---Does not change the input vector, but creates a new vector.
function Vector:trimmed(max_length) end

---@param max_length number Maximum allowed length of the vector.
---@return Vector # Itself – the trimmed vector.
---Trim the vector to `max_length`, i.e. return a vector that points in the same
---direction as the source vector, but has a magnitude smaller or equal to
---`max_length`.
function Vector:trimInplace(max_length) end
