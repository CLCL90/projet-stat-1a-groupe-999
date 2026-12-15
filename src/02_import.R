bucket_name <- "claurendeau"
file_path <- "diffusion/projet/input/loto_201911.csv"

loto_raw <- aws.s3::s3read_using(
  FUN = readr::read_delim,
  delim = ";",
  object = file_path,
  bucket = bucket_name,
  locale = readr::locale(decimal_mark = ","),
  opts = list("region" = "")
)

aws.s3::s3write_using(
  loto,
  FUN = readr::write_csv,
  object = "loto.csv",
  bucket = bucket_name
)
