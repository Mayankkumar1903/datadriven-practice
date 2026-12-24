from pyspark.sql import functions as F

results_df = (
  err_tracks.filter(
    (F.col("first_at") >= F.to_timestamp(F.lit("2026-01-01 00:00:00")))
    & (F.col("first_at") < F.to_timestamp(F.lit("2026-07-01 00:00:00")))
    & F.col("svc_name").isNotNull()
    & F.col("count").isNotNull()
  )
  .groupBy("svc_name")
  .agg(F.max(F.col("count")).alias("max_error_count"))
  .orderBy(F.col("max_error_count").desc(), F.col("svc_name").asc())
)

results_df.show()
