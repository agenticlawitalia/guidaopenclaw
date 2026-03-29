// server.ts - Server MCP per il gestionale interno
import { McpServer } from "@modelcontextprotocol/sdk/server/mcp.js";
import { StdioServerTransport } from
  "@modelcontextprotocol/sdk/server/stdio.js";
import { z } from "zod";

const server = new McpServer({
  name: "gestionale-interno",
  version: "1.0.0",
});

// Definisci un tool
server.tool(
  "cerca_fattura",
  "Cerca una fattura nel gestionale per numero o cliente",
  {
    query: z.string().describe("Numero fattura o nome cliente"),
    anno: z.number().optional().describe("Anno fiscale"),
  },
  async ({ query, anno }) => {
    // Qui va la logica di ricerca nel tuo gestionale
    const risultati = await gestionaleAPI.cercaFattura(query,
                                                       anno);
    return {
      content: [{
        type: "text",
        text: JSON.stringify(risultati, null, 2)
      }]
    };
  }
);

// Avvia il server
const transport = new StdioServerTransport();
await server.connect(transport);
