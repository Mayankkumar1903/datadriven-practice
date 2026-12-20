from pyspark.sql import functions as f
from pyspark.sql.window import Window

results = data_pipes.withColumn("status_total_rows_in",F.sum(F.col("rows_in")).over(Window.partitionBy("status")))
          .select(
            "pipe_id",
            "pipe_name",
            "status",
            "rows_in",
            "rows_out",
            "start_at",
            "dur_secs" ,
            "status_total_rows_in"           
            )


results.show()
