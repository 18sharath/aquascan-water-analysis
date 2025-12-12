#!/bin/bash
# simple water analysis demo script
# generates output.csv and summary.txt in the workspace

OUTPUT_CSV="output.csv"
SUMMARY="summary.txt"

echo "sample_id,ph,conductivity,notes" > "$OUTPUT_CSV"
echo "S1,7.1,250,OK" >> "$OUTPUT_CSV"
echo "S2,6.4,320,check turbidity" >> "$OUTPUT_CSV"
echo "S3,8.0,210,alkaline" >> "$OUTPUT_CSV"

echo "Analysis run at: $(date)" > "$SUMMARY"
echo "Records generated: $(wc -l < "$OUTPUT_CSV")" >> "$SUMMARY"
echo "Average pH: $(awk -F, 'NR>1{sum+=$2; n++} END{if(n>0) printf \"%.2f\", sum/n; else print 0}' "$OUTPUT_CSV")" >> "$SUMMARY"

# print a short console output (Jenkins will show this)
echo "=== AquaScan analysis complete ==="
echo "Generated $OUTPUT_CSV and $SUMMARY"
