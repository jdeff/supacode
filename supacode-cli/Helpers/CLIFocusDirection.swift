import ArgumentParser

/// Focus direction for `surface goto` argument parsing.
/// Keep in sync with `SurfaceFocusDirection` in `supacode/Domain/SplitDirection.swift`.
nonisolated enum CLIFocusDirection: String, CaseIterable, ExpressibleByArgument {
  case left
  case right
  case up
  case down
  case previous
  case next
}
