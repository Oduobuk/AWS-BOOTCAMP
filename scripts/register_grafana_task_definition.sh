#!/bin/bash
# Script to register Grafana task definition.

TASK_DEFINITION_FILE="/home/david/AWS BOOTCAMP/scripts/grafana-task-definition.json"

if [ ! -f "$TASK_DEFINITION_FILE" ]; then
    echo "Error: Task definition file not found at $TASK_DEFINITION_FILE"
    exit 1
fi

echo "Registering Grafana task definition from $TASK_DEFINITION_FILE..."
aws ecs register-task-definition --cli-input-json "file://$TASK_DEFINITION_FILE"

if [ $? -ne 0 ]; then
    echo "Error: Failed to register Grafana task definition."
    exit 1
fi

echo "Grafana task definition registered successfully."
