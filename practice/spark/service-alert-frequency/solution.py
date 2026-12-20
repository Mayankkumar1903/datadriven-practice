from pyspark.sql import functions as F
from pyspark.sql.window import Window

result_df = (
  spark.table("alert_events")
  .groupBy("svc_name")
  .agg(F.count("alert_id").alias("occurence_count"))
  .withColumn(
    "rnk",
    F.dense_rank().over(Window.orderBy(F.col("occurence_count").desc())),
  )
  .orderBy(F.col("occurence_count").desc(), F.col("svc_name").asc())
)
