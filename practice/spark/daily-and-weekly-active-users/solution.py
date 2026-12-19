from pyspark.sql import functions as F

dau_df = (
  user_sessions.filter(F.col("session_start").isNotNull() & F.col("user_id").isNotNull())
  .withColumn("activity_date", F.to_date(F.col("session_start")))
  .groupBy("activity_date")
  .agg(F.countDistinct("user_id").alias("dau"))
  .orderBy(F.col("activity_date").asc())
)

dau_df.show()
