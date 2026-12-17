from pyspark.sql import functions as f
results_df = (
      orders.filter(F.col('region').isNotNull())
        .groupBy('region')
        .agg(
            F.count('order_id').alias('order_count'),
            F.sum('profit').alias('total_profit'),
            F.avg('profit').alias('avg_profit')
          )
        .filter(F.col('avg_profit')>740)
        .select('region','order_count','total_profit')
        .orderBy(F.col('total_profit').desc(),F.col('region').asc())
  )

results_df.show()
