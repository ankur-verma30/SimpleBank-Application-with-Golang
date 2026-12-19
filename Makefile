
postgres:
	docker run --name postgres-db -e POSTGRES_PASSWORD=ankur@1234 -p 32768:5432 -d postgres:15-alpine

createdb:
	docker exec -it postgres-db createdb --username=postgres --owner=postgres simple_bank

dropdb:
	docker exec -it postgres-db dropdb simple_bank

migrateup:
	migrate -path db/migration -database "postgresql://postgres:ankur@1234@localhost:32768/simple_bank?sslmode=disable" -verbose up

migratedown:
	migrate -path db/migration -database "postgresql://postgres:ankur@1234@localhost:32768/simple_bank?sslmode=disable" -verbose down

sqlc:
	docker run --rm -v "$(CURDIR):/src" -w /src sqlc/sqlc generate

test:
	go test -v -cover ./...
	
.PHONY: createdb dropdb postgres migrateup migratedown sqlc test
