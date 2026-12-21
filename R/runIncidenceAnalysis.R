#' Run MTXlab CohortIncidence Analysis
#'
#' @description
#' Executes the CohortIncidence analysis for the MTXlab study.
#'
#' @param connectionDetails Database connection details.
#' @param cdmDatabaseSchema CDM schema.
#' @param cohortDatabaseSchema Schema containing the cohort table.
#' @param cohortTable Name of the cohort table.
#' @param workDatabaseSchema Optional scratch schema for temp tables.
#' @param sourceName Database/source name.
#' @param refId Source reference ID.
#' @param outputFolder Optional folder to save results.
#'
#' @return A data frame containing incidence summary results.
#'
#' @export
runIncidenceAnalysis <- function(
    connectionDetails,
    cdmDatabaseSchema,
    cohortDatabaseSchema,
    cohortTable,
    workDatabaseSchema = cohortDatabaseSchema,
    sourceName,
    refId = 1,
    outputFolder = NULL
) {

  options(sqlRenderTempEmulationSchema = workDatabaseSchema)

  targetDefs <- list(
      CohortIncidence::createCohortRef(id = 33, name = "Atopic Dermatitis ALT"),
      CohortIncidence::createCohortRef(id = 34, name = "Atopic Dermatitis eGFR"),
      CohortIncidence::createCohortRef(id = 35, name = "Atopic Dermatitis Creatinine EU"),
      CohortIncidence::createCohortRef(id = 36, name = "Atopic Dermatitis Creatinine USA"),
      CohortIncidence::createCohortRef(id = 37, name = "Atopic Dermatitis Hemoglobin EU"),
      CohortIncidence::createCohortRef(id = 38, name = "Atopic Dermatitis Hemoglobin USA"),
      CohortIncidence::createCohortRef(id = 39, name = "Atopic Dermatitis Leucocytes EU"),
      CohortIncidence::createCohortRef(id = 40, name = "Atopic Dermatitis Leucocytes USA"),
      CohortIncidence::createCohortRef(id = 41, name = "Atopic Dermatitis Platelets"),
      CohortIncidence::createCohortRef(id = 42, name = "Psoriasis ALT"),
      CohortIncidence::createCohortRef(id = 43, name = "Psoriasis eGFR"),
      CohortIncidence::createCohortRef(id = 44, name = "Psoriasis Creatinine EU"),
      CohortIncidence::createCohortRef(id = 45, name = "Psoriasis Creatinine USA"),
      CohortIncidence::createCohortRef(id = 46, name = "Psoriasis Hemoglobin EU"),
      CohortIncidence::createCohortRef(id = 47, name = "Psoriasis Hemoglobin USA"),
      CohortIncidence::createCohortRef(id = 48, name = "Psoriasis Leucocytes EU"),
      CohortIncidence::createCohortRef(id = 49, name = "Psoriasis Leucocytes USA"),
      CohortIncidence::createCohortRef(id = 50, name = "Psoriasis Platelets"),
      CohortIncidence::createCohortRef(id = 51, name = "Rheumatoid Arthritis ALT"),
      CohortIncidence::createCohortRef(id = 52, name = "Rheumatoid Arthritis eGFR"),
      CohortIncidence::createCohortRef(id = 53, name = "Rheumatoid Arthritis Creatinine EU"),
      CohortIncidence::createCohortRef(id = 54, name = "Rheumatoid Arthritis Creatinine USA"),
      CohortIncidence::createCohortRef(id = 55, name = "Rheumatoid Arthritis Hemoglobin EU"),
      CohortIncidence::createCohortRef(id = 56, name = "Rheumatoid Arthritis Hemoglobin USA"),
      CohortIncidence::createCohortRef(id = 57, name = "Rheumatoid Arthritis Leucocytes EU"),
      CohortIncidence::createCohortRef(id = 58, name = "Rheumatoid Arthritis Leucocytes USA"),
      CohortIncidence::createCohortRef(id = 59, name = "Rheumatoid Arthritis Platelets"),
      CohortIncidence::createCohortRef(id = 60, name = "Psoriatic Arthritis ALT"),
      CohortIncidence::createCohortRef(id = 61, name = "Psoriatic Arthritis eGFR"),
      CohortIncidence::createCohortRef(id = 62, name = "Psoriatic Arthritis Creatinine EU"),
      CohortIncidence::createCohortRef(id = 63, name = "Psoriatic Arthritis Creatinine USA"),
      CohortIncidence::createCohortRef(id = 64, name = "Psoriatic Arthritis Hemoglobin EU"),
      CohortIncidence::createCohortRef(id = 65, name = "Psoriatic Arthritis Hemoglobin USA"),
      CohortIncidence::createCohortRef(id = 66, name = "Psoriatic Arthritis Leucocytes EU"),
      CohortIncidence::createCohortRef(id = 67, name = "Psoriatic Arthritis Leucocytes USA"),
      CohortIncidence::createCohortRef(id = 68, name = "Psoriatic Arthritis Platelets"),
      CohortIncidence::createCohortRef(id = 69, name = "Crohn's Disease ALT"),
      CohortIncidence::createCohortRef(id = 70, name = "Crohn's Disease eGFR"),
      CohortIncidence::createCohortRef(id = 71, name = "Crohn's Disease Creatinine EU"),
      CohortIncidence::createCohortRef(id = 72, name = "Crohn's Disease Creatinine USA"),
      CohortIncidence::createCohortRef(id = 73, name = "Crohn's Disease Hemoglobin EU"),
      CohortIncidence::createCohortRef(id = 74, name = "Crohn's Disease Hemoglobin USA"),
      CohortIncidence::createCohortRef(id = 75, name = "Crohn's Disease Leucocytes EU"),
      CohortIncidence::createCohortRef(id = 76, name = "Crohn's Disease Leucocytes USA"),
      CohortIncidence::createCohortRef(id = 77, name = "Crohn's Disease Platelets"),
      CohortIncidence::createCohortRef(id = 78, name = "Ulcerative Colitis ALT"),
      CohortIncidence::createCohortRef(id = 79, name = "Ulcerative Colitis eGFR"),
      CohortIncidence::createCohortRef(id = 80, name = "Ulcerative Colitis Creatinine EU"),
      CohortIncidence::createCohortRef(id = 81, name = "Ulcerative Colitis Creatinine USA"),
      CohortIncidence::createCohortRef(id = 82, name = "Ulcerative Colitis Hemoglobin EU"),
      CohortIncidence::createCohortRef(id = 83, name = "Ulcerative Colitis Hemoglobin USA"),
      CohortIncidence::createCohortRef(id = 84, name = "Ulcerative Colitis Leucocytes EU"),
      CohortIncidence::createCohortRef(id = 85, name = "Ulcerative Colitis Leucocytes USA"),
      CohortIncidence::createCohortRef(id = 86, name = "Ulcerative Colitis Platelets"),
      CohortIncidence::createCohortRef(id = 87, name = "Overall ALT"),
      CohortIncidence::createCohortRef(id = 88, name = "Overall eGFR"),
      CohortIncidence::createCohortRef(id = 89, name = "Overall Creatinine EU"),
      CohortIncidence::createCohortRef(id = 90, name = "Overall Creatinine USA"),
      CohortIncidence::createCohortRef(id = 91, name = "Overall Hemoglobin EU"),
      CohortIncidence::createCohortRef(id = 92, name = "Overall Hemoglobin USA"),
      CohortIncidence::createCohortRef(id = 93, name = "Overall Leucocytes EU"),
      CohortIncidence::createCohortRef(id = 94, name = "Overall Leucocytes USA"),
      CohortIncidence::createCohortRef(id = 95, name = "Overall Platelets")
  )

  outcomeDefs <- list(
    CohortIncidence::createOutcomeDef(id = 10, name = "ALT", cohortId = 10),
    CohortIncidence::createOutcomeDef(id = 11, name = "eGFR", cohortId = 11),
    CohortIncidence::createOutcomeDef(id = 12, name = "Creatinine EU", cohortId = 12),
    CohortIncidence::createOutcomeDef(id = 13, name = "Creatinine USA", cohortId = 13),
    CohortIncidence::createOutcomeDef(id = 14, name = "Hemoglobin EU", cohortId = 14),
    CohortIncidence::createOutcomeDef(id = 15, name = "Hemoglobin USA", cohortId = 15),
    CohortIncidence::createOutcomeDef(id = 16, name = "Leucocytes EU", cohortId = 16),
    CohortIncidence::createOutcomeDef(id = 17, name = "Leucocytes USA", cohortId = 17),
    CohortIncidence::createOutcomeDef(id = 18, name = "Platelets", cohortId = 18),
    CohortIncidence::createOutcomeDef(id = 28, name = "Liver failure", cohortId = 28),
    CohortIncidence::createOutcomeDef(id = 29, name = "Kidney failure", cohortId = 29),
    CohortIncidence::createOutcomeDef(id = 30, name = "Anemia", cohortId = 30),
    CohortIncidence::createOutcomeDef(id = 31, name = "Leucopenia", cohortId = 31),
    CohortIncidence::createOutcomeDef(id = 32, name = "Thrombocytopenia", cohortId = 32)
  )

  tarDefs <- list(
    CohortIncidence::createTimeAtRiskDef(
      id = 1,
      startWith = "start",
      startOffset = 0,
      endWith = "end",
      endOffset = 182
    ),
    CohortIncidence::createTimeAtRiskDef(
      id = 2,
      startWith = "start",
      startOffset = 182,
      endWith = "end",
      endOffset = 730
    ),
    CohortIncidence::createTimeAtRiskDef(
      id = 3,
      startWith = "start",
      startOffset = 730,
      endWith = "end",
      endOffset = 1825
    ),
    CohortIncidence::createTimeAtRiskDef(
      id = 4,
      startWith = "start",
      startOffset = 1825,
      endWith = "end",
      endOffset = 3650
    ),
    CohortIncidence::createTimeAtRiskDef(
      id = 5,
      startWith = "start",
      startOffset = 0,
      endWith = "end",
      endOffset = 3650
    )
  )

  incidenceAnalysis <- CohortIncidence::createIncidenceAnalysis(
    targets = c(
      24843, 24844, 24845, 24846, 24847, 24848, 24849, 24850, 24851,
      24852, 24853, 24854, 24886, 24887, 24888, 24889, 24890, 24891,
      24892, 24893, 24894, 24895, 24896, 24897, 24898, 24899, 24900,
      24901, 24902, 24903, 24904, 24905, 24906, 24907, 24908, 24909,
      24910, 24911, 24912, 24913, 24914, 24915, 24916, 24917, 24918,
      24919, 24920, 24921, 24922, 24923, 24924, 24925, 24926, 24927,
      24769, 24770, 24840, 24771, 24841, 24772, 24842, 24773, 24774
    ),
    outcomes = c(
      24180, 24181, 24190, 24191,
      24185, 24186, 24187, 24188,
      24183, 24655, 24656, 24657,
      24658, 24659
    ),
    tars = c(1, 2, 3, 4, 5)
  )

  incidenceDesign <- CohortIncidence::createIncidenceDesign(
    targetDefs = targetDefs,
    outcomeDefs = outcomeDefs,
    tars = tarDefs,
    analysisList = list(incidenceAnalysis)
  )
  
cohortTableFull <- if (grepl("\\.", cohortTable)) {
  cohortTable
} else {
  paste(getOption("sqlRenderTempEmulationSchema"),
        cohortTable,
        sep = ".")
}
    
  buildOptions <- CohortIncidence::buildOptions(
    cohortTable = cohortTableFull,
    outcomeCohortTable = cohortTableFull,
    cdmDatabaseSchema = cdmDatabaseSchema,
    sourceName = sourceName,
    refId = refId
  )

  results <- CohortIncidence::executeAnalysis(
    connectionDetails = connectionDetails,
    incidenceDesign = incidenceDesign,
    buildOptions = buildOptions
  )

  incidenceSummary <- results$incidence_summary
  incidenceSummary$Database <- sourceName

  if (!is.null(outputFolder)) {
      
    if (!dir.exists(outputFolder)) {
      dir.create(outputFolder, recursive = TRUE)
    }

    openxlsx::write.xlsx(
      incidenceSummary,
      file.path(
        outputFolder,
        paste0("IncidenceRates_", sourceName, ".xlsx")
      ),
      overwrite = TRUE
    )
  }

  return(incidenceSummary)
}
