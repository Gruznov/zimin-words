import ZiminF33.Certificate.Check

/-- Rows 0 to 255. -/
theorem ZiminF33.Cert.page00_checked : checkRange 256 0 = true := by decide +kernel
