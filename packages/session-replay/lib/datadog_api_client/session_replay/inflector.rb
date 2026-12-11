require 'zeitwerk'

module DatadogAPIClient::SessionReplay
  class SessionReplayInflector < Zeitwerk::Inflector
    def camelize(basename, abspath)
      model_name = "#{abspath.match(%r{datadog_api_client/session_replay/(v[0-9])/})&.captures&.first}.#{basename}"
      overrides[model_name] || basename.split('_').each(&:capitalize!).join
    end

    def overrides
      @overrides ||= {
        # Models
          "v2.jsonapi_error_item" => "JSONAPIErrorItem",
          "v2.jsonapi_error_item_source" => "JSONAPIErrorItemSource",
          "v2.jsonapi_error_response" => "JSONAPIErrorResponse",
          "v2.playlist" => "Playlist",
          "v2.playlist_array" => "PlaylistArray",
          "v2.playlist_data" => "PlaylistData",
          "v2.playlist_data_attributes" => "PlaylistDataAttributes",
          "v2.playlist_data_attributes_created_by" => "PlaylistDataAttributesCreatedBy",
          "v2.playlist_data_type" => "PlaylistDataType",
          "v2.playlists_session" => "PlaylistsSession",
          "v2.playlists_session_array" => "PlaylistsSessionArray",
          "v2.playlists_session_data" => "PlaylistsSessionData",
          "v2.playlists_session_data_attributes" => "PlaylistsSessionDataAttributes",
          "v2.session_id_array" => "SessionIdArray",
          "v2.session_id_data" => "SessionIdData",
          "v2.snapshot" => "Snapshot",
          "v2.snapshot_array" => "SnapshotArray",
          "v2.snapshot_create_request" => "SnapshotCreateRequest",
          "v2.snapshot_create_request_data" => "SnapshotCreateRequestData",
          "v2.snapshot_create_request_data_attributes" => "SnapshotCreateRequestDataAttributes",
          "v2.snapshot_data" => "SnapshotData",
          "v2.snapshot_data_attributes" => "SnapshotDataAttributes",
          "v2.snapshot_update_request" => "SnapshotUpdateRequest",
          "v2.snapshot_update_request_data" => "SnapshotUpdateRequestData",
          "v2.snapshot_update_request_data_attributes" => "SnapshotUpdateRequestDataAttributes",
          "v2.snapshot_update_request_data_type" => "SnapshotUpdateRequestDataType",
          "v2.viewership_history_session_array" => "ViewershipHistorySessionArray",
          "v2.viewership_history_session_data" => "ViewershipHistorySessionData",
          "v2.viewership_history_session_data_attributes" => "ViewershipHistorySessionDataAttributes",
          "v2.viewership_history_session_data_type" => "ViewershipHistorySessionDataType",
          "v2.watch" => "Watch",
          "v2.watch_data" => "WatchData",
          "v2.watch_data_attributes" => "WatchDataAttributes",
          "v2.watch_data_type" => "WatchDataType",
          "v2.watcher_array" => "WatcherArray",
          "v2.watcher_data" => "WatcherData",
          "v2.watcher_data_attributes" => "WatcherDataAttributes",
          "v2.watcher_data_type" => "WatcherDataType",
        # APIs
        "v2.rum_replay_heatmaps_api" => "RumReplayHeatmapsAPI",
        "v2.rum_replay_playlists_api" => "RumReplayPlaylistsAPI",
        "v2.rum_replay_sessions_api" => "RumReplaySessionsAPI",
        "v2.rum_replay_viewership_api" => "RumReplayViewershipAPI"
        }
    end
  end
end