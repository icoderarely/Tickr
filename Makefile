# Load .env file if present
include .env
export

MIGRATIONS_DIR=./migrations

# ===== COMMANDS =====

# Create a new migration
migrate-create:
	@migrate create -ext sql -dir $(MIGRATIONS_DIR) -seq $(name)

# Run all up migrations
migrate-up:
	@migrate -path $(MIGRATIONS_DIR) -database "$(DATABASE_URL)" up

# Rollback last migration
migrate-down:
	@migrate -path $(MIGRATIONS_DIR) -database "$(DATABASE_URL)" down 1

# Rollback all migrations
migrate-down-all:
	@migrate -path $(MIGRATIONS_DIR) -database "$(DATABASE_URL)" down

# Force version (use if migration gets stuck)
migrate-force:
	@migrate -path $(MIGRATIONS_DIR) -database "$(DATABASE_URL)" force $(version)

# Show current migration version
migrate-version:
	@migrate -path $(MIGRATIONS_DIR) -database "$(DATABASE_URL)" version
