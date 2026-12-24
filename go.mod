module github.com/GeneStevens/seq-plugin

go 1.27.5

require github.com/GeneStevens/seq v0.0.0-20261224093541-a6a96bf4b5e2

require (
	ergo.services/application/observer v0.3.1 // indirect
	ergo.services/ergo v1.999.330 // indirect
	ergo.services/meta/sse v0.3.1 // indirect
	github.com/GeneStevens/seq-world v0.0.0-20261224104547-0b7b2a0e7c23 // the packs the tests serve: nothing imports it, so go mod tidy drops it (check-pins.sh says so)
	github.com/jackc/pgpassfile v1.0.0 // indirect
	github.com/jackc/pgservicefile v0.0.0-20240606120523-5a60cdf6a761 // indirect
	github.com/jackc/pgx/v5 v5.11.0 // indirect
	github.com/jackc/puddle/v2 v2.2.2 // indirect
	golang.org/x/sync v0.22.0 // indirect
	golang.org/x/text v0.41.0 // indirect
	google.golang.org/protobuf v1.36.12 // indirect
	gopkg.in/yaml.v3 v3.0.1 // indirect
)
