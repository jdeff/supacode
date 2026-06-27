import Testing

@testable import supacode

struct SurfaceFocusDirectionTests {
  @Test(
    arguments: [
      (SurfaceFocusDirection.left, GhosttySplitAction.FocusDirection.left),
      (.right, .right),
      (.up, .top),
      (.down, .down),
      (.previous, .previous),
      (.next, .next),
    ]
  )
  func mapsOntoGhosttyFocusDirection(
    direction: SurfaceFocusDirection,
    expected: GhosttySplitAction.FocusDirection
  ) {
    #expect(GhosttySplitAction.FocusDirection(direction) == expected)
  }

  @Test(
    arguments: [
      ("left", SurfaceFocusDirection.left),
      ("right", .right),
      ("up", .up),
      ("down", .down),
      ("previous", .previous),
      ("next", .next),
    ]
  )
  func parsesRawValue(raw: String, expected: SurfaceFocusDirection) {
    #expect(SurfaceFocusDirection(rawValue: raw) == expected)
  }

  @Test func rejectsUnknownRawValue() {
    #expect(SurfaceFocusDirection(rawValue: "diagonal") == nil)
  }
}
