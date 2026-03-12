local ls = require("luasnip")
local s = ls.snippet
local sn = ls.snippet_node         -- For potential nesting if needed later
local isn = ls.indent_snippet_node -- Useful for maintaining indentation
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node                      -- Function nodes
local c = ls.choice_node                        -- Choice nodes
local d = ls.dynamic_node                       -- Dynamic nodes
local fmt = require("luasnip.extras.fmt").fmt   -- String formatting, very useful!
local fmta = require("luasnip.extras.fmt").fmta -- Auto-formatting version
local rep = require("luasnip.extras").rep       -- Repetition node

return {
  -- Basic Coding Snippets
  s("pl_import", {
    t("import polars as pl")
  }),

  s("pl_read_csv", fmt([[
df = pl.read_csv(
    "{}",
    has_header={},
    separator="{}",
    # try_parse_dates={}
)
{}
]], {
    i(1, "path/to/your/file.csv"),
    i(2, "True"),
    i(3, ","),
    i(4, "True"), -- Keep placeholder for commented part
    i(0)
  })),

  s("pl_read_parquet", fmt([[
df = pl.read_parquet(
    "{}",
    # columns={},  # Optional list of columns
    # use_pyarrow={}
)
{}
]], {
    i(1, "path/to/your/file.parquet"),
    i(2, "None"),
    i(3, "False"),
    i(0)
  })),

  s("pl_write_csv", fmt([[
{}.write_csv(
    "{}",
    separator="{}"
)
{}
]], {
    i(1, "df"),
    i(2, "path/to/output.csv"),
    i(3, ","),
    i(0)
  })),

  s("pl_write_parquet", fmt([[
{}.write_parquet(
    "{}",
    compression="{}"  # Options: 'uncompressed', 'snappy', 'gzip', 'lzo', 'brotli', 'lz4', 'zstd'
)
{}
]], {
    i(1, "df"),
    i(2, "path/to/output.parquet"),
    i(3, "zstd"),
    i(0)
  })),

  s("pl_select", fmt([[
selected_df = {}.select([
    pl.col("{}"),
    pl.col("{}").alias("{}"),
    # pl.all(),  # Select all columns
    # pl.exclude("col_to_drop"), # Select all except specified
])
{}
]], {
    i(1, "df"),
    i(2, "column_a"),
    i(3, "column_b"),
    i(4, "new_name"),
    i(0)
  })),

  s("pl_filter", fmt([[
filtered_df = {}.filter(
    (pl.col("{}") {} {}) &  # Example condition 1 (AND)
    (pl.col("{}").is_in([{}])) | # Example condition 2 (OR)
    (pl.col("{}").is_not_null())
)
{}
]], {
    i(1, "df"),
    i(2, "column_name"),
    c(3, { t(">"), t("<"), t("=="), t("!="), t(">="), t("<=") }), -- Choice node for operator
    i(4, "value"),
    i(5, "other_column"),
    i(6, "'A', 'B'"), -- Note: User needs to input the list content
    i(7, "another_column"),
    i(0)
  })),

  s("pl_with_columns", fmt([[
transformed_df = {}.with_columns([
    (pl.col("{}") + pl.col("{}")).alias("{}"),
    pl.lit({}).alias("{}"),
    pl.when(pl.col("{}") > {})
      .then(pl.lit("{}"))
      .otherwise(pl.lit("{}"))
      .alias("{}")
])
{}
]], {
    i(1, "df"),
    i(2, "col_a"),
    i(3, "col_b"),
    i(4, "sum_cols"),
    i(5, "some_value"),
    i(6, "literal_col"),
    i(7, "condition_col"),
    i(8, "threshold"),
    i(9, "value_if_true"),
    i(10, "value_if_false"),
    i(11, "conditional_col"),
    i(0)
  })),

  s("pl_group_by_agg", fmt([[
aggregated_df = {}.group_by(
    "{}"  # Can be a list: ["col1", "col2"]
).agg([
    pl.sum("{}").alias("{}"),
    pl.mean("{}").alias("{}"),
    pl.count().alias("record_count"),
    pl.first("{}").alias("first_value"),
    pl.n_unique("{}").alias("unique_ids"),
])
{}
]], {
    i(1, "df"),
    i(2, "grouping_col"),
    i(3, "value_col"),
    i(4, "total_value"),
    i(5, "another_col"),
    i(6, "avg_another"),
    i(7, "some_col"),
    i(8, "id_col"),
    i(0)
  })),

  s("pl_join", fmt([[
joined_df = {}.join(
    {},
    on="{}",  # Can be a list: ["key1", "key2"]
    how="{}"  # Options: 'inner', 'left', 'outer', 'semi', 'anti', 'cross'
)
{}
]], {
    i(1, "left_df"),
    i(2, "right_df"),
    i(3, "join_key_column"),
    c(4, { t("inner"), t("left"), t("outer"), t("semi"), t("anti"), t("cross") }),
    i(0)
  })),

  s("pl_sort", fmt([[
sorted_df = {}.sort(
    "{}",  # Can be a list: ["col1", "col2"]
    descending={}  # Can be a boolean or list of booleans matching columns
)
{}
]], {
    i(1, "df"),
    i(2, "column_to_sort_by"),
    i(3, "False"),
    i(0)
  })),

  s("pl_fill_null_lit", fmt([[
filled_df = {}.fill_null({}) # Fills all nulls with the literal value
# To fill specific columns:
# filled_df = {}.with_columns([
#     pl.col("{}").fill_null({}).alias("{}")
# ])
{}
]], {
    i(1, "df"),
    i(2, "0"),
    rep(1), -- Repeat the first insert node (df)
    i(3, "column_name"),
    i(4, "value"),
    rep(3), -- Repeat the column name
    i(0)
  })),

  s("pl_fill_null_strategy", fmt([[
filled_df = {}.fill_null(strategy="{}") # Options: 'forward', 'backward', 'mean', 'min', 'max', 'zero', 'one'
# Note: Strategy applies per column independently.
# Use .select() or .with_columns() to apply different strategies/values per column:
# filled_df = {}.select([
#     pl.all().exclude(["col_a", "col_b"]),
#     pl.col('col_a').fill_null(0),
#     pl.col('col_b').fill_null(strategy='mean')
# ])
{}
]], {
    i(1, "df"),
    c(2, { t("forward"), t("backward"), t("mean"), t("min"), t("max"), t("zero"), t("one") }),
    rep(1), -- Repeat df
    i(0)
  })),

  s("pl_scan_csv", fmt([[
lf = pl.scan_csv(
    "{}",
    has_header={},
    separator="{}",
    # try_parse_dates={}
)
{}
]], {
    i(1, "path/to/your/file.csv"),
    i(2, "True"),
    i(3, ","),
    i(4, "True"),
    i(0)
  })),

  s("pl_scan_parquet", fmt([[
lf = pl.scan_parquet(
    "{}",
    # use_pyarrow={}
)
{}
]], {
    i(1, "path/to/your/file.parquet"),
    i(2, "False"),
    i(0)
  })),

  s("pl_collect", fmt([[
df = {}.collect(streaming={})
{}
]], {
    i(1, "lazy_frame"),
    i(2, "False"),
    i(0)
  })),

  s("pl_inspect", fmt([[
print({}.head({}))
print({}.tail({}))
print({}.schema)
print({}.describe())
{}
]], {
    i(1, "df"),
    i(2, "5"),
    rep(1), -- Repeat df
    i(3, "5"),
    rep(1), -- Repeat df
    rep(1), -- Repeat df
    i(0)
  })),

  -- More complex coding snippets
  s("pl_window_func", fmt([[
windowed_df = {}.with_columns([
    pl.sum("{}").over("{}").alias("{}"),
    pl.col("{}").rank(method="{}").over("{}").alias("{}"),
    pl.col("{}").lag({}).over("{}").alias("{}")
    # Add more window functions as needed...
])
{}
]], {
    i(1, "df"),
    i(2, "value_col"),
    i(3, "partition_col"),
    i(4, "sum_over_partition"),
    i(5, "order_col"),
    c(6, { t("ordinal"), t("dense"), t("min"), t("max"), t("average") }),
    rep(3), -- Repeat partition_col
    i(7, "rank_in_partition"),
    rep(2), -- Repeat value_col
    i(8, "1"),
    rep(3), -- Repeat partition_col
    i(9, "lagged_value"),
    i(0)
  })),

  s("pl_str_extract", fmt([[
extracted_df = {}.with_columns([
    pl.col("{}").str.extract(r"{}", {}).alias("{}") # Group index starts at 1
])
{}
]], {
    i(1, "df"),
    i(2, "string_col"),
    i(3, "regex_pattern"), -- User needs to be careful with Lua escapes vs Python raw string
    i(4, "1"),
    i(5, "extracted_group"),
    i(0)
  })),

  s("pl_str_replace", fmt([[
replaced_df = {}.with_columns([
    pl.col("{}").str.replace("{}", "{}", literal={}).alias("{}") # Set literal=True for non-regex
])
{}
]], {
    i(1, "df"),
    i(2, "string_col"),
    i(3, "pattern_to_find"),
    i(4, "replacement_value"),
    i(5, "False"),
    i(6, "replaced_col"),
    i(0)
  })),

  s("pl_dt_extract", fmt([[
datetime_df = {}.with_columns([
    pl.col("{}").dt.year().alias("year"),
    pl.col("{}").dt.month().alias("month"),
    pl.col("{}").dt.day().alias("day"),
    pl.col("{}").dt.weekday().alias("weekday"), # Monday=1, Sunday=7
    pl.col("{}").dt.hour().alias("hour"),
])
{}
]], {
    i(1, "df"),
    i(2, "datetime_col"),
    rep(2),
    rep(2),
    rep(2),
    rep(2),
    i(0)
  })),

  s("pl_unnest", fmt([[
unnested_df = {}.unnest("{}")
{}
]], {
    i(1, "df"),
    i(2, "struct_column_name"),
    i(0)
  })),

  s("pl_explode", fmt([[
exploded_df = {}.explode("{}")
{}
]], {
    i(1, "df"),
    i(2, "list_column_name"),
    i(0)
  })),

  s("pl_pivot", fmt([[
pivoted_df = {}.pivot(
    index="{}", # Column(s) to keep as rows
    columns="{}", # Column whose unique values become new column headers
    values="{}", # Column whose values populate the new columns
    aggregate_function="{}" # How to handle duplicates ('first', 'sum', 'mean', 'median', 'min', 'max', 'count')
)
{}
]], {
    i(1, "df"),
    i(2, "index_col"),
    i(3, "columns_col"),
    i(4, "values_col"),
    c(5, { t("first"), t("sum"), t("mean"), t("median"), t("min"), t("max"), t("count") }),
    i(0)
  })),

  s("pl_melt", fmt([[
melted_df = {}.melt(
    id_vars=["{}", "{}"], # Columns to keep as identifiers
    value_vars=["{}", "{}"], # Columns to unpivot (often selected automatically if not specified)
    variable_name="{}", # Name for the new column holding original column names
    value_name="{}" # Name for the new column holding the values
)
{}
]], {
    i(1, "df"),
    i(2, "id_col1"),
    i(3, "id_col2"),
    i(4, "val_col1"),
    i(5, "val_col2"),
    i(6, "variable"),
    i(7, "value"),
    i(0)
  })),

  s("pl_concat", fmt([[
combined_df = pl.concat(
    [{}, {}],
    how="{}" # 'vertical' (stacking), 'diagonal', 'horizontal' (less common)
)
{}
]], {
    i(1, "df1"),
    i(2, "df2"),
    c(3, { t("vertical"), t("diagonal"), t("horizontal") }),
    i(0)
  })),

  s("pl_group_agg_cond", fmt([[
conditional_agg_df = {}.group_by("{}").agg([
    pl.sum("{}").filter(pl.col("{}") == {}).alias("{}"),
    pl.count().filter(pl.col("{}") > {}).alias("{}")
])
{}
]], {
    i(1, "df"),
    i(2, "grouping_col"),
    i(3, "value_col"),
    i(4, "condition_col"),
    i(5, "condition_value"),
    i(6, "conditional_sum"),
    rep(4), -- Repeat condition_col
    i(7, "another_value"),
    i(8, "conditional_count"),
    i(0)
  })),

  s("pl_map_elements", fmt([[
# WARNING: map_elements can be significantly slower than native Polars expressions.
# Use only when necessary for complex logic not covered by built-ins.
mapped_df = {}.with_columns([
    pl.col("{}").map_elements(
        lambda {}: {},
        return_dtype=pl.{}, # Specify the exact Polars return data type!
        strategy="{}" # 'thread_local' or 'serial'
    ).alias("{}")
])
{}
]], {
    i(1, "df"),
    i(2, "input_col"),
    i(3, "x"),
    i(4, "# your custom function logic here e.g., x * 2 if x else 0"),
    i(5, "Float64"), -- Example data type
    c(6, { t("thread_local"), t("serial") }),
    i(7, "mapped_col"),
    i(0)
  })),

  s("pl_lazy_cte", fmt([[
# Define the CTE (intermediate step)
lf_cte = (
    {}
    .filter(pl.col("{}") > {})
    # ... more steps for the CTE
    .select(["{}", "{}"])
)

# Use the CTE in the main query
lf_final = (
    {}
    .join(lf_cte.alias("cte"), on="{}", how="inner")
    # ... more steps using the CTE (referenced by alias 'cte')
    .select([
        pl.col("*").exclude("cte"), # Exclude intermediate CTE columns if needed
        pl.col("{}").alias("value_from_cte")
    ])
)

# result_df = lf_final.collect()
{}
]], {
    i(1, "source_lazyframe"),
    i(2, "filter_col"),
    i(3, "value"),
    i(4, "col_a"),
    i(5, "col_b"),
    i(6, "main_lazyframe"),
    rep(4), -- Repeat col_a (join key)
    rep(5), -- Repeat col_b
    i(0)
  })),

  -- Even More Snippets
  s("pl_cast", fmt([[
casted_df = {}.with_columns([
    pl.col("{}").cast(pl.{}),
    pl.col("{}").cast(pl.{}),
    pl.col("{}").cast(pl.{}), # Often needs strptime first if not auto-detected
    # pl.all().cast(pl.Utf8) # Example: Cast all columns to string
])
{}
]], {
    i(1, "df"),
    i(2, "column_to_cast"),
    i(3, "Int64"),
    i(4, "another_col"),
    i(5, "Float32"),
    i(6, "date_str_col"),
    i(7, "Date"),
    i(0)
  })),

  s("pl_drop_cols", fmt([[
reduced_df = {}.drop(["{}", "{}"])
{}
]], {
    i(1, "df"),
    i(2, "col_to_drop1"),
    i(3, "col_to_drop2"),
    i(0)
  })),

  s("pl_rename", fmt([[
renamed_df = {}.rename({{
    "{}": "{}",
    "{}": "{}"
}})
{}
]], {
    i(1, "df"),
    i(2, "old_col_name1"),
    i(3, "new_col_name1"),
    i(4, "old_col_name2"),
    i(5, "new_col_name2"),
    i(0)
  })),

  s("pl_unique", fmt([[
# Find duplicate rows
duplicates_df = {}.filter(pl.col("{}").is_duplicated()) # Check based on all columns or a subset

# Get unique rows
unique_df = {}.unique(subset=["{}", "{}"], keep="{}", maintain_order=True)
# keep: 'first', 'last', 'any', 'none' (returns duplicates)
{}
]], {
    i(1, "df"),
    i(2, "subset_col"),
    rep(1), -- Repeat df
    rep(2), -- Repeat subset_col
    i(3, "another_col"),
    c(4, { t("first"), t("last"), t("any"), t("none") }),
    i(0)
  })),

  s("pl_drop_nulls", fmt([[
cleaned_df = {}.drop_nulls(subset=["{}"]) # Optional: specify subset of columns where nulls cause drop
{}
]], {
    i(1, "df"),
    i(2, "column_to_check"),
    i(0)
  })),

  s("pl_str_to_datetime", fmt([[
parsed_df = {}.with_columns([
    pl.col("{}").str.strptime(
        pl.{}, # Target Polars type (Date, Datetime, Time)
        format="{}", # Format code (e.g., %Y-%m-%d, %d/%m/%Y, %+, etc.)
        # strict={}, # Error if format doesn't match
        # exact={} # Requires exact format match
    ).alias("{}")
])
{}
]], {
    i(1, "df"),
    i(2, "string_date_col"),
    c(3, { t("Datetime"), t("Date"), t("Time") }),
    i(4, "%Y-%m-%d %H:%M:%S"),
    i(5, "True"),
    i(6, "True"),
    i(7, "parsed_datetime_col"),
    i(0)
  })),

  s("pl_read_schema_csv", fmt([[
schema = {{
    "{}": pl.{},
    "{}": pl.{},
    "{}": pl.{},
    "{}": pl.{} # Polars will try to parse dates if specified
}}

df = pl.read_csv(
    "{}",
    dtypes=schema,
    # has_header=True,
    # separator=",",
    # try_parse_dates=False # Usually false if schema defines Date/Datetime types
)
{}
]], {
    i(1, "col_A"), i(2, "Int32"),
    i(3, "col_B"), i(4, "Utf8"),
    i(5, "col_C"), i(6, "Float64"),
    i(7, "col_D"), i(8, "Date"),
    i(9, "path/to/your/file.csv"),
    i(0)
  })),

  s("pl_read_ndjson", fmt([[
df = pl.read_ndjson(
    "{}",
    # schema={} # Optional schema definition
)
{}
]], {
    i(1, "path/to/your/file.ndjson"),
    i(2, "None"),
    i(0)
  })),

  s("pl_write_json", fmt([[
# Write as row-oriented JSON objects
{}.write_json("{}", row_oriented=True, pretty={})

# Write as newline delimited JSON (NDJSON)
# {}.write_ndjson("{}")
{}
]], {
    i(1, "df"),
    i(2, "path/to/output.json"),
    i(3, "False"),
    rep(1), -- Repeat df
    i(4, "path/to/output.ndjson"),
    i(0)
  })),

  s("pl_read_db", fmt([[
# Requires connectorx feature to be installed: pip install 'polars[database]'
query = "SELECT {}, {} FROM {} WHERE {}"
connection_uri = "{}" # Example for PostgreSQL

df = pl.read_database(
    query=query,
    connection=connection_uri,
    # partition_on="{}", # Optional: Column to partition query on (numeric/date)
    # partition_num={}, # Optional: Number of partitions
    # engine="{}" # 'connectorx' or 'adbc'
)
{}
]], {
    i(1, "col1"),
    i(2, "col2"),
    i(3, "your_table"),
    i(4, "condition"),
    i(5, "postgresql://user:pass@host:port/database"),
    i(6, "partition_col"),
    i(7, "10"),
    c(8, { t("connectorx"), t("adbc") }),
    i(0)
  })),
}
