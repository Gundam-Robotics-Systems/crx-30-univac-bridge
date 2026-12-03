# Add inside (lib_symbols ... ) in build_battery_charger.py:
"""
    (symbol "RT_Mechanical:Metro_Backplate_3_4in" (in_bom yes) (on_sheet yes)
      (property "Reference" "MP1" (at 0 5.08 0))
      (property "Value" "Metro_6061_AL_Backplate_3_4in_Bolt" (at 0 2.54 0))
      (property "Footprint" "RT_Mechanical:Metro_Chassis_Mount_3_4in" (at 0 0 0) (hide yes))
    )
"""

# Add inside COMPONENT INSTANTIATION MATRIX in build_battery_charger.py:
"""
  (symbol (lib_id "RT_Mechanical:Metro_Backplate_3_4in") (at 25.4 101.6 0) (unit 1)
    (uuid "00000000-0000-0000-0000-00000000b340")
    (property "Reference" "MP1" (at 25.4 93.98 0))
    (property "Value" "Metro_6061_AL_Backplate_3_4in_Bolt" (at 25.4 96.52 0))
  )
"""
