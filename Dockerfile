# JustTranscribe MCP server (stdio). Zero dependencies: just Node and one file.
#   docker run -i --rm -e JUSTTRANSCRIBE_API_KEY=jt_live_... justtranscribe/justtranscribe-mcp
FROM node:22-alpine
LABEL org.opencontainers.image.title="JustTranscribe MCP" \
      org.opencontainers.image.description="Transcribe audio, video and public links into timestamped text from any MCP client" \
      org.opencontainers.image.url="https://justtranscribe.ai/mcp" \
      org.opencontainers.image.documentation="https://justtranscribe.ai/mcp" \
      org.opencontainers.image.source="https://github.com/bramontiventures/justtranscribe-mcp" \
      org.opencontainers.image.vendor="JustTranscribe" \
      org.opencontainers.image.licenses="MIT"
WORKDIR /app
COPY package.json index.mjs LICENSE ./
USER node
ENTRYPOINT ["node", "index.mjs"]
