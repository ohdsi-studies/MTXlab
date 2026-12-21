.KMDefinitions <- data.frame(
  condition = c(
    rep("Atopic dermatitis", 9),
    rep("Psoriasis", 9),
    rep("Rheumatoid arthritis", 9),
    rep("Psoriatic arthritis", 9),
    rep("Crohn's Disease", 9),
    rep("Ulcerative Colitis", 9),
    rep("Overall", 9)
  ),
  targetId = c(
    # AD
33, 34, 35, 36, 37, 38, 39, 40, 41,

    # Psoriasis
42, 43, 44, 45, 46, 47, 48, 49, 50,

    # RA
51, 52, 53, 54, 55, 56, 57, 58, 59,

    #PsA
60, 61, 62, 63, 64, 65, 66, 67, 68,

    #Crohn's 
69, 70, 71, 72, 73, 74, 75, 76, 77,

    #Ulcerative colitis
78, 79, 80, 81, 82, 83, 84, 85, 86,

    #Overall
87, 88, 89, 90, 91, 92, 93, 94, 95

  ),
  outcomeId = rep(
    c(
      10, 11, 12, 13,
      14, 15, 16, 17,
      18
    ),
    9
  ),
  laboratoryValue = rep(
    c(
      "ALT (150 - 1000)",
      "eGFR (10 - 45)",
      "Creatinine EU (125 - 500)",
      "Creatinine USA (125 - 500)",
      "Hemoglobin EU (2 - 6)",
      "Hemoglobin USA (2 - 6)",
      "Leucocytes EU (0.5 - 2.0)",
      "Leucocytes USA (0.5 - 2.0)",
      "Platelets (10 - 100)"
    ),
    9
  )
)
