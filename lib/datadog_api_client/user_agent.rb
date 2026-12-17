# Define user-agent.

require 'rbconfig'
require 'httparty'

module DatadogAPIClient
  # @api private
  def self.agent_user_agent_comment
    rules = [
      ['claude-code', %w[CLAUDECODE CLAUDE_CODE], %w[]],
      ['cursor', %w[CURSOR_AGENT], %w[CURSOR_TRACE_ID]],
      ['codex', %w[CODEX OPENAI_CODEX], %w[CODEX_SESSION_ID CODEX_THREAD_ID CODEX_VERSION CODEX_SANDBOX CODEX_CI]],
      ['opencode', %w[OPENCODE], %w[]],
      ['aider', %w[AIDER], %w[]],
      ['cline', %w[CLINE], %w[]],
      ['windsurf', %w[WINDSURF_AGENT], %w[]],
      ['github-copilot', %w[GITHUB_COPILOT COPILOT_CLI], %w[COPILOT_AGENT_SESSION_ID]],
      ['amazon-q', %w[AMAZON_Q AWS_Q_DEVELOPER], %w[]],
      ['gemini-code', %w[GEMINI_CODE_ASSIST], %w[]],
      ['gemini-cli', %w[GEMINI_CLI], %w[]],
      ['sourcegraph-cody', %w[SRC_CODY], %w[]],
      ['pi-dev', %w[PI_CODING_AGENT], %w[]],
      ['devin', %w[], %w[DEVIN_SESSION_ID]],
      ['hermes', %w[HERMES_AGENT], %w[]],
      ['generic-agent', %w[AGENT], %w[]],
    ]
    rule = rules.find do |_name, truthy, present|
      truthy.any? { |key| %w[1 true].include?(ENV[key].to_s.b.downcase) } ||
        present.any? { |key| !ENV[key].to_s.empty? }
    end
    rule ? "; ai-agent #{rule.first}" : ''
  end
  private_class_method :agent_user_agent_comment

  USER_AGENT = format(
    'datadog-api-client-ruby/%<version>s (ruby %<ruver>s; os %<os>s; arch %<arch>s; httparty-version %<httparty_version>s%<agent_comment>s)',
    version: VERSION,
    ruver: RUBY_VERSION,
    os: RbConfig::CONFIG['host_os'].downcase,
    arch: RbConfig::CONFIG['host_cpu'],
    httparty_version: HTTParty::VERSION,
    agent_comment: agent_user_agent_comment
  )
end
