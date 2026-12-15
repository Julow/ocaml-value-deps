let x' = 42

module M = struct
  let y = x' + 1
end

module T2 = Test2

let x = M.y + T2.z
