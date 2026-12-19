from pyspark.sql import functions as F

results_df = cloud_costs.filter(F.lower(F.trim(F.col('provider'))).isin('gcp','azure'))\
              .filter(F.col('amount').isNotNull())\
              .select('amount')\
              .orderBy(F.col('amount').asc())
              
results_df.show()
