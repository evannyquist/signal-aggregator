#!/bin/bash

# Ralph Wiggum Loop for Signal Aggregator MVP
# Runs Claude Code iteratively until all user stories complete

MAX_ITERATIONS=50
PROGRESS_FILE="progress.txt"
PRD_FILE="PRD.json"

# Initialize progress file if it doesn't exist
if [ ! -f "$PROGRESS_FILE" ]; then
    echo "# Signal Aggregator MVP - Progress Log" > "$PROGRESS_FILE"
    echo "" >> "$PROGRESS_FILE"
    echo "Started: $(date)" >> "$PROGRESS_FILE"
    echo "" >> "$PROGRESS_FILE"
fi

echo "🚀 Starting Ralph Wiggum Loop"
echo "Max iterations: $MAX_ITERATIONS"
echo ""

for i in $(seq 1 $MAX_ITERATIONS); do
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "📍 Iteration $i of $MAX_ITERATIONS"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    
    # Check if all stories are complete
    INCOMPLETE=$(grep -c '"passes": false' "$PRD_FILE" 2>/dev/null || echo "0")
    if [ "$INCOMPLETE" -eq 0 ]; then
        echo "✅ All user stories complete!"
        echo ""
        echo "Completed: $(date)" >> "$PROGRESS_FILE"
        exit 0
    fi
    
    echo "📋 Remaining stories: $INCOMPLETE"
    echo ""
    
    # Run Claude Code with the prompt
    OUTPUT=$(cat PROMPT.md | claude --print 2>&1)
    
    echo "$OUTPUT"
    
    # Check for completion signal
    if echo "$OUTPUT" | grep -q "<promise>COMPLETE</promise>"; then
        echo ""
        echo "✅ Story completed, continuing to next..."
        echo ""
    else
        echo ""
        echo "⚠️  No completion signal, continuing anyway..."
        echo ""
    fi
    
    # Small delay to prevent rate limiting
    sleep 2
done

echo "⏰ Max iterations reached"
echo "Check progress.txt and PRD.json for status"