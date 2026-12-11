# Session Replay

`datadog_api_client-session_replay`

## Description

Replay sessions, playlists, heatmaps and viewership.

Manage heatmap snapshots for RUM replay sessions. Create, update, delete, and retrieve snapshots to visualize user interactions on specific views.

Create and manage playlists of RUM replay sessions. Organize, categorize, and share collections of replay sessions for analysis and collaboration.

Retrieve segments for RUM replay sessions.
Access session replay data stored in event platform or blob storage.

Track and manage RUM replay session viewership. Monitor who watches replay sessions and maintain watch history for audit and analytics purposes.

## Installation

```sh
gem install datadog_api_client-session_replay
```

## Getting Started

```ruby
require 'datadog_api_client/session_replay'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::SessionReplay::V2::RumReplayHeatmapsAPI.new
# Define the arguments of the call first.
p api_instance.create_replay_heatmap_snapshot(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
