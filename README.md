# HuBMAP Neo4j Docker

The current release is based on the official docker image `neo4j:5.26.35-community` with the database files and logs mounted for data persistence across container restarts.

## Spin up the neo4j container (shown for localhost)

We can start the neo4j container by:

````
./neo4j-docker.sh localhost start
````

And to stop the service:

````
./neo4j-docker.sh localhost stop
````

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
4. Log in Neo4j browser using the username and password stored in the copied database.
5. Change the password in Cypher:
```cypher
ALTER CURRENT USER SET PASSWORD FROM 'old-password' TO 'new-password';
```
*(Or, click the username on the menu bar then click "Change DB User Password")*

