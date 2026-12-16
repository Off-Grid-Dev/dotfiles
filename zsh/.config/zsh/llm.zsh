# ~/.config/zsh/llm.zsh
# Local, offline LLM via llama.cpp. Models live in ~/Models.
#
#   llm          start Gemma 4 12B chat server  → http://127.0.0.1:8080 (web chat + OpenAI API)
#   llm-embed    start EmbeddingGemma server    → http://127.0.0.1:8081 (for Obsidian RAG)
#   llm-think    same as llm, with thinking on (slower, smarter)
#   llm-stop     stop both
#
# Run each in its own WezTerm pane (⌃A v); ⌃C stops it. Both bind to localhost only.

LLM_DIR=~/Models
LLM_CHAT=$LLM_DIR/gemma-4-12b-it-qat-q4_0.gguf
LLM_MMPROJ=$LLM_DIR/mmproj-gemma-4-12b-it-qat-q4_0.gguf
LLM_EMBED=$LLM_DIR/embeddinggemma-300M-Q8_0.gguf

llm() {
  [[ -f $LLM_CHAT ]] || { print -u2 "missing $LLM_CHAT (still downloading? run ~/Models/fetch.sh)"; return 1; }
  local -a vision=()
  [[ -f $LLM_MMPROJ ]] && vision=(--mmproj $LLM_MMPROJ)
  ( sleep 4 && open http://127.0.0.1:8080 ) &!
  llama-server -m $LLM_CHAT $vision \
    --alias gemma-4-12b \
    --host 127.0.0.1 --port 8080 \
    -ngl 99 -fa on -c 16384 --jinja --reasoning off "$@"
}

llm-embed() {
  [[ -f $LLM_EMBED ]] || { print -u2 "missing $LLM_EMBED"; return 1; }
  llama-server -m $LLM_EMBED \
    --alias embeddinggemma \
    --host 127.0.0.1 --port 8081 \
    --embedding -ngl 99 -c 2048 "$@"
}

# Same as llm, but Gemma thinks before answering (slower, better for hard problems)
llm-think() { llm --reasoning on "$@"; }

llm-stop() { pkill -f 'llama-server .*--port 808[01]' && print "stopped" || print "nothing running"; }
