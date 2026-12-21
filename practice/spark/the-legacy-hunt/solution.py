from pyspark.sql import functions as F

result_df = (
  spark.table("data_pipes")
  .withColumn("run_date", F.to_date(F.col("start_at")))
  .filter(F.col("run_date") < F.lit("2026-05-01").cast("date"))
  .groupBy("run_date")
  .agg(F.count("pipe_id").alias("pipe_cnt"))
  .filter(F.col("pipe_cnt") >= 1)
  .select("run_date")
  .orderBy(F.col("run_date").asc())
)

result_df.show()
