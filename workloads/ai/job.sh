#!/bin/bash
#SBATCH --job-name=ai-test
#SBATCH --output=output.log

echo "Running on $(hostname)"

docker run --rm ai-workload
