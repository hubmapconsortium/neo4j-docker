# HuBMAP Neo4j Docker

The current release is based on the official Docker image `neo4j:5.26.35-community` with database files and logs mounted under `./<env>/data` and `./<env>/logs` for persistence across container restarts.

## Configuration

All environments (`localhost`, `dev`, and `prod`) share a single `docker-compose.yml` and `.env` file:

1. Create `.env` in this directory (with `localhost` active and `dev` / `prod` commented out by default):

```env
ENV=localhost
NEO4J_HEAP_SIZE=1G
NEO4J_PAGECACHE_SIZE=1G
NEO4J_MEM_LIMIT=4G
NEO4J_MEM_RESERVATION=2G

# ENV=dev
# NEO4J_HEAP_SIZE=3G
# NEO4J_PAGECACHE_SIZE=3G
# NEO4J_MEM_LIMIT=8G
# NEO4J_MEM_RESERVATION=6G

# ENV=prod
# NEO4J_HEAP_SIZE=4G
# NEO4J_PAGECACHE_SIZE=4G
# NEO4J_MEM_LIMIT=14G
# NEO4J_MEM_RESERVATION=10G
```

2. `docker-compose.yml` enforces required variables with `${VAR:?err}` so missing or empty values fail immediately rather than falling back to silent defaults.
3. `neo4j-docker.sh` verifies `.env` exists before invoking `docker compose` and passes `ENV` matching the selected environment (`localhost`, `dev`, or `prod`).

## Spin up or stop the Neo4j container

Start the Neo4j container for an environment (`localhost`, `dev`, or `prod`):

```bash
./neo4j-docker.sh localhost start
```

Stop the service:

```bash
./neo4j-docker.sh localhost stop
```

## Data backup

Create a timestamped `.tar.gz` archive of `<env>/data` into a target backup directory:

```bash
./neo4j-data-backup.sh localhost /path/to/backups
```

## Copy or restore a database between instances

Use this workflow to recover from a backup or refresh a local or development instance (such as `dev` or `localhost`) from a `prod` data snapshot.

1. Stop the target container so no files or transaction logs are actively locked:

```bash
./neo4j-docker.sh localhost stop
```

2. Replace the target `data` directory (for example, `localhost/data`) with the new `data` directory from your `prod` copy or backup archive. Ensure directory permissions match the container's Neo4j user if needed.
3. Start the container with the updated `data` directory:

```bash
./neo4j-docker.sh localhost start
```

4. Log in to Neo4j Browser using the username and password stored in the copied database.
5. Change the password in Cypher:

```cypher
ALTER CURRENT USER SET PASSWORD FROM 'old-password' TO 'new-password';
```

*(Or, click the username on the menu bar then click "Change DB User Password")*