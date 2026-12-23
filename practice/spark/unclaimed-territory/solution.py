from pyspark.sql import functions as f

results_df = (
            orders.filter(f.col('region').isNotNull())\
            .groupBy('region')\
            .agg(f.sum(f.col('profit')).alias('total_profit'),f.count(f.col('order_id')).alias('order_count'))\
            .select('region','total_profit','order_count')\
            .orderBy(f.col('total_profit').desc())

  )


results_df.show()
