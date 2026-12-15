require 'zeitwerk'

module DatadogAPIClient::Containers
  class ContainersInflector < Zeitwerk::Inflector
    def camelize(basename, abspath)
      model_name = "#{abspath.match(%r{datadog_api_client/containers/(v[0-9])/})&.captures&.first}.#{basename}"
      overrides[model_name] || basename.split('_').each(&:capitalize!).join
    end

    def overrides
      @overrides ||= {
        # Models
          "v2.api_error_response" => "APIErrorResponse",
          "v2.cluster_autoscaling_recommendation_allocation" => "ClusterAutoscalingRecommendationAllocation",
          "v2.cluster_autoscaling_recommendation_alternate_instance_type" => "ClusterAutoscalingRecommendationAlternateInstanceType",
          "v2.cluster_autoscaling_recommendation_attributes" => "ClusterAutoscalingRecommendationAttributes",
          "v2.cluster_autoscaling_recommendation_data" => "ClusterAutoscalingRecommendationData",
          "v2.cluster_autoscaling_recommendation_resources" => "ClusterAutoscalingRecommendationResources",
          "v2.cluster_autoscaling_recommendations_meta" => "ClusterAutoscalingRecommendationsMeta",
          "v2.cluster_autoscaling_recommendations_response" => "ClusterAutoscalingRecommendationsResponse",
          "v2.cluster_autoscaling_recommendation_totals" => "ClusterAutoscalingRecommendationTotals",
          "v2.cluster_autoscaling_recommendation_type" => "ClusterAutoscalingRecommendationType",
          "v2.container" => "Container",
          "v2.container_attributes" => "ContainerAttributes",
          "v2.container_group" => "ContainerGroup",
          "v2.container_group_attributes" => "ContainerGroupAttributes",
          "v2.container_group_relationships" => "ContainerGroupRelationships",
          "v2.container_group_relationships_link" => "ContainerGroupRelationshipsLink",
          "v2.container_group_relationships_links" => "ContainerGroupRelationshipsLinks",
          "v2.container_group_type" => "ContainerGroupType",
          "v2.container_image" => "ContainerImage",
          "v2.container_image_attributes" => "ContainerImageAttributes",
          "v2.container_image_flavor" => "ContainerImageFlavor",
          "v2.container_image_group" => "ContainerImageGroup",
          "v2.container_image_group_attributes" => "ContainerImageGroupAttributes",
          "v2.container_image_group_images_relationships_link" => "ContainerImageGroupImagesRelationshipsLink",
          "v2.container_image_group_relationships" => "ContainerImageGroupRelationships",
          "v2.container_image_group_relationships_links" => "ContainerImageGroupRelationshipsLinks",
          "v2.container_image_group_type" => "ContainerImageGroupType",
          "v2.container_image_item" => "ContainerImageItem",
          "v2.container_image_meta" => "ContainerImageMeta",
          "v2.container_image_meta_page" => "ContainerImageMetaPage",
          "v2.container_image_meta_page_type" => "ContainerImageMetaPageType",
          "v2.container_images_response" => "ContainerImagesResponse",
          "v2.container_images_response_links" => "ContainerImagesResponseLinks",
          "v2.container_image_type" => "ContainerImageType",
          "v2.container_image_vulnerabilities" => "ContainerImageVulnerabilities",
          "v2.container_item" => "ContainerItem",
          "v2.container_meta" => "ContainerMeta",
          "v2.container_meta_page" => "ContainerMetaPage",
          "v2.container_meta_page_type" => "ContainerMetaPageType",
          "v2.containers_response" => "ContainersResponse",
          "v2.containers_response_links" => "ContainersResponseLinks",
          "v2.container_type" => "ContainerType",
          "v2.jsonapi_error_item" => "JSONAPIErrorItem",
          "v2.jsonapi_error_item_source" => "JSONAPIErrorItemSource",
          "v2.jsonapi_error_response" => "JSONAPIErrorResponse",
        # APIs
        "v2.container_images_api" => "ContainerImagesAPI",
        "v2.containers_api" => "ContainersAPI",
        "v2.orchestration_api" => "OrchestrationAPI"
        }
    end
  end
end