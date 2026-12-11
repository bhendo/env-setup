function claude-bedrock --description "claude via AWS Bedrock regardless of project settings"
    set -l bedrock_token (security find-generic-password -a $USER -s claude-code-bedrock -w 2>/dev/null)
    or return
    set -lx AWS_BEARER_TOKEN_BEDROCK $bedrock_token

    command claude --settings ~/.claude/settings-bedrock.json $argv
end
