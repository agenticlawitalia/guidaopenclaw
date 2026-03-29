# Per servizi che richiedono isolamento
docker pull mcp/server-airtable:latest
docker run -d --name mcp-airtable \
  -e AIRTABLE_API_KEY="pat_xxx" \
  -p 3100:3100 \
  mcp/server-airtable:latest
