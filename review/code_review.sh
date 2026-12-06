#!/bin/sh

report_dir="report_$(date "+%Y-%m-%d_%H-%M-%S")"
output_dir="/home/admin/demo/crcg_demo/reports/$report_dir"
mkdir -p "$output_dir"

# Move text files to new report folders
mv /home/admin/demo/crcg_demo/reports/*.txt "$output_dir"

# Find all modified Python files
FILES=$(git diff --cached --name-only --diff-filter=ACM | grep '\.py$')

if [ -z "$FILES" ]; then
  echo "No Python files to check."
  exit 0
fi

# Clean the review.md file before starting
> "$output_dir/review.md"

# Review each modified Python file
for FILE in $FILES; do
  content=$(cat "$FILE")
  prompt="\n Review this code, provide suggestions for improvement, coding best practices, improve readability, and maintainability. Remove any code smells and anti-patterns. Provide code examples for your suggestion. Respond in markdown format. If the file does not have any code or does not need any changes, say 'No changes needed'."

  # get model review suggestions
  suggestions=$(docker exec ollama ollama run codellama "Code: $content $prompt")

  # Add output to review.md
  echo "## AI Code Review: $report_dir" >> "$output_dir/review.md"
  echo "## Review for $FILE" >> "$output_dir/review.md"
  echo " " >> "$output_dir/review.md"
  echo "$suggestions" >> "$output_dir/review.md"
  echo " " >> "$output_dir/review.md"
  echo "---" >> "$output_dir/review.md"
  echo " " >> "$output_dir/review.md"
done

echo "All Python files were reviewed in this code review."
exit 0
