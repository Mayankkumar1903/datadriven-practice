from pyspark.sql import functions as F

results_df = (
  orders.filter(
    F.lower(F.col("status")).isin("shipped", "completed")
    & F.col("region").isNotNull()
    & (F.col("profit") > 1200)
  )
  .select("region")
  .distinct()
)

results_df.show()
