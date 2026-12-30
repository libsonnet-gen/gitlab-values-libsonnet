{
  // Installation & configuration of ai-gateway The ai-gateway chart deploys the HTTP API (for AI features like code suggestions) and the gRPC duo-workflow-service as separate Deployments, each with its own Service: <release>-ai-gateway-api and <release>-ai-gateway-duo-workflow (port 50052). Service discovery settings are under global.ai-gateway above.
  aiGateway: {
    // URL of the GitLab instance the AI Gateway calls. Empty values default to the GitLab URL derived from global.hosts.
    gitlab: {
      // Default: `""`
      withApiUrl(apiUrl): { 'ai-gateway'+: { gitlab+: { apiUrl: apiUrl } } },
      // Default: `""`
      withUrl(url): { 'ai-gateway'+: { gitlab+: { url: url } } },
    },
    // The combined <release>-ai-gateway Service is deprecated and removed in ai-gateway chart 0.17.0. While enabled, the API pod also runs duo-workflow-service and the Gateway API routes use this Service. Set false once GitLab Duo uses the new Services. https://docs.gitlab.com/charts/charts/ai-gateway/#move-to-the-separate-ai-gateway-services
    ingress: {
      // Default: `false`
      withEnabled(enabled): { 'ai-gateway'+: { ingress+: { enabled: enabled } } },
    },
    init: {
      withContainerSecurityContext(containerSecurityContext): { 'ai-gateway'+: { init+: { containerSecurityContext: containerSecurityContext } } },
      // **Note:** This function merges passed data with existing values
      withContainerSecurityContextMixin(containerSecurityContext): { 'ai-gateway'+: { init+: { containerSecurityContext+: containerSecurityContext } } },
    },
    // URL of the GitLab instance the AI Gateway calls. Empty values default to the GitLab URL derived from global.hosts.
    withGitlab(gitlab): { 'ai-gateway'+: { gitlab: gitlab } },
    // URL of the GitLab instance the AI Gateway calls. Empty values default to the GitLab URL derived from global.hosts.
    //
    // **Note:** This function merges passed data with existing values
    withGitlabMixin(gitlab): { 'ai-gateway'+: { gitlab+: gitlab } },
    // The combined <release>-ai-gateway Service is deprecated and removed in ai-gateway chart 0.17.0. While enabled, the API pod also runs duo-workflow-service and the Gateway API routes use this Service. Set false once GitLab Duo uses the new Services. https://docs.gitlab.com/charts/charts/ai-gateway/#move-to-the-separate-ai-gateway-services
    withIngress(ingress): { 'ai-gateway'+: { ingress: ingress } },
    // The combined <release>-ai-gateway Service is deprecated and removed in ai-gateway chart 0.17.0. While enabled, the API pod also runs duo-workflow-service and the Gateway API routes use this Service. Set false once GitLab Duo uses the new Services. https://docs.gitlab.com/charts/charts/ai-gateway/#move-to-the-separate-ai-gateway-services
    //
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { 'ai-gateway'+: { ingress+: ingress } },
    withInit(init): { 'ai-gateway'+: { init: init } },
    // **Note:** This function merges passed data with existing values
    withInitMixin(init): { 'ai-gateway'+: { init+: init } },
    // Default: `false`
    withInstall(install): { 'ai-gateway'+: { install: install } },
  },
  // Configuration of jetstack/cert-manager
  certmanager: {
    config: {
      // Default: `true`
      withEnableGatewayAPI(enableGatewayAPI): { certmanager+: { config+: { enableGatewayAPI: enableGatewayAPI } } },
    },
    withConfig(config): { certmanager+: { config: config } },
    // **Note:** This function merges passed data with existing values
    withConfigMixin(config): { certmanager+: { config+: config } },
    // Default: `true`
    withInstallCRDs(installCRDs): { certmanager+: { installCRDs: installCRDs } },
    // Default: `"certmanager"`
    withNameOverride(nameOverride): { certmanager+: { nameOverride: nameOverride } },
  },
  // Values of the `certmanager-issuer` subchart.
  certmanagerIssuer: {
    common: {
      withLabels(labels): { 'certmanager-issuer'+: { common+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { 'certmanager-issuer'+: { common+: { labels+: labels } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { 'certmanager-issuer'+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { 'certmanager-issuer'+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { 'certmanager-issuer'+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { 'certmanager-issuer'+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { 'certmanager-issuer'+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { 'certmanager-issuer'+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `65534`
      withRunAsGroup(runAsGroup): { 'certmanager-issuer'+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { 'certmanager-issuer'+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `65534`
      withRunAsUser(runAsUser): { 'certmanager-issuer'+: { containerSecurityContext+: { runAsUser: runAsUser } } },
    },
    rbac: {
      // Default: `true`
      withCreate(create): { 'certmanager-issuer'+: { rbac+: { create: create } } },
    },
    resources: {
      requests: {
        // Default: `"50m"`
        withCpu(cpu): { 'certmanager-issuer'+: { resources+: { requests+: { cpu: cpu } } } },
      },
      withRequests(requests): { 'certmanager-issuer'+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { 'certmanager-issuer'+: { resources+: { requests+: requests } } },
    },
    withCommon(common): { 'certmanager-issuer'+: { common: common } },
    // **Note:** This function merges passed data with existing values
    withCommonMixin(common): { 'certmanager-issuer'+: { common+: common } },
    withContainerSecurityContext(containerSecurityContext): { 'certmanager-issuer'+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { 'certmanager-issuer'+: { containerSecurityContext+: containerSecurityContext } },
    // Pod-level DNS configuration. Overrides `global.dnsConfig` when set. See https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config
    withDnsConfig(dnsConfig): { 'certmanager-issuer'+: { dnsConfig: dnsConfig } },
    // Pod-level DNS configuration. Overrides `global.dnsConfig` when set. See https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { 'certmanager-issuer'+: { dnsConfig+: dnsConfig } },
    // Priority class assigned to pods
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { 'certmanager-issuer'+: { priorityClassName: priorityClassName } },
    withRbac(rbac): { 'certmanager-issuer'+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { 'certmanager-issuer'+: { rbac+: rbac } },
    withResources(resources): { 'certmanager-issuer'+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { 'certmanager-issuer'+: { resources+: resources } },
    // Configure an ACME Issuer in cert-manager. Only used if global.ingress.configureCertmanager is true.
    //
    // Default: `"https://acme-v02.api.letsencrypt.org/directory"`
    withServer(server): { 'certmanager-issuer'+: { server: server } },
    // Default: `1800`
    withTtlSecondsAfterFinished(ttlSecondsAfterFinished): { 'certmanager-issuer'+: { ttlSecondsAfterFinished: ttlSecondsAfterFinished } },
    // Default: `false`
    withUseNewIngressForCerts(useNewIngressForCerts): { 'certmanager-issuer'+: { useNewIngressForCerts: useNewIngressForCerts } },
  },
  envoyGateway: {
    config: {
      envoyGateway: {
        gateway: {
          // Default: `"gateway.envoyproxy.io/gitlab-gatewayclass-controller"`
          withControllerName(controllerName): { 'envoy-gateway'+: { config+: { envoyGateway+: { gateway+: { controllerName: controllerName } } } } },
        },
        withGateway(gateway): { 'envoy-gateway'+: { config+: { envoyGateway+: { gateway: gateway } } } },
        // **Note:** This function merges passed data with existing values
        withGatewayMixin(gateway): { 'envoy-gateway'+: { config+: { envoyGateway+: { gateway+: gateway } } } },
      },
      withEnvoyGateway(envoyGateway): { 'envoy-gateway'+: { config+: { envoyGateway: envoyGateway } } },
      // **Note:** This function merges passed data with existing values
      withEnvoyGatewayMixin(envoyGateway): { 'envoy-gateway'+: { config+: { envoyGateway+: envoyGateway } } },
    },
    deployment: {
      pod: {
        annotations: {
          // Default: `"19001"`
          withGitlabComPrometheusPort(gitlabComPrometheusPort): { 'envoy-gateway'+: { deployment+: { pod+: { annotations+: { 'gitlab.com/prometheus_port': gitlabComPrometheusPort } } } } },
          // Default: `"true"`
          withGitlabComPrometheusScrape(gitlabComPrometheusScrape): { 'envoy-gateway'+: { deployment+: { pod+: { annotations+: { 'gitlab.com/prometheus_scrape': gitlabComPrometheusScrape } } } } },
        },
        withAnnotations(annotations): { 'envoy-gateway'+: { deployment+: { pod+: { annotations: annotations } } } },
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { 'envoy-gateway'+: { deployment+: { pod+: { annotations+: annotations } } } },
      },
      withPod(pod): { 'envoy-gateway'+: { deployment+: { pod: pod } } },
      // **Note:** This function merges passed data with existing values
      withPodMixin(pod): { 'envoy-gateway'+: { deployment+: { pod+: pod } } },
    },
    withConfig(config): { 'envoy-gateway'+: { config: config } },
    // **Note:** This function merges passed data with existing values
    withConfigMixin(config): { 'envoy-gateway'+: { config+: config } },
    withDeployment(deployment): { 'envoy-gateway'+: { deployment: deployment } },
    // **Note:** This function merges passed data with existing values
    withDeploymentMixin(deployment): { 'envoy-gateway'+: { deployment+: deployment } },
  },
  gatewayApiResources: {
    class: {
      // Default: `"gateway.envoyproxy.io/gitlab-gatewayclass-controller"`
      withControllerName(controllerName): { gatewayApiResources+: { class+: { controllerName: controllerName } } },
      // Render the chart-managed GatewayClass. Defaults to the value of global.gatewayApi.configureEnvoy, unless set explicitly.
      withEnabled(enabled): { gatewayApiResources+: { class+: { enabled: enabled } } },
      // Default: `"gitlab-gw"`
      withName(name): { gatewayApiResources+: { class+: { name: name } } },
    },
    envoy: {
      // Gateway-wide ClientTrafficPolicy. Applies to every listener that no section-scoped policy covers, for example registry-web, pages-web and all listeners in HTTP-only mode. Strips the trailing dot from the Host header before route matching, as NGINX does: Gateway API hostnames cannot contain a trailing dot, so clients sending an absolute FQDN (`host.`) otherwise get a 404. Set `headers: null` to drop the default.
      clientTrafficPolicySpec: {
        headers: {
          host: {
            // Default: `true`
            withStripTrailingHostDot(stripTrailingHostDot): { gatewayApiResources+: { envoy+: { clientTrafficPolicySpec+: { headers+: { host+: { stripTrailingHostDot: stripTrailingHostDot } } } } } },
          },
          withHost(host): { gatewayApiResources+: { envoy+: { clientTrafficPolicySpec+: { headers+: { host: host } } } } },
          // **Note:** This function merges passed data with existing values
          withHostMixin(host): { gatewayApiResources+: { envoy+: { clientTrafficPolicySpec+: { headers+: { host+: host } } } } },
        },
        withHeaders(headers): { gatewayApiResources+: { envoy+: { clientTrafficPolicySpec+: { headers: headers } } } },
        // **Note:** This function merges passed data with existing values
        withHeadersMixin(headers): { gatewayApiResources+: { envoy+: { clientTrafficPolicySpec+: { headers+: headers } } } },
      },
      metrics: {
        envoyGateway: {
          serviceMonitor: {
            withAdditionalLabels(additionalLabels): { gatewayApiResources+: { envoy+: { metrics+: { envoyGateway+: { serviceMonitor+: { additionalLabels: additionalLabels } } } } } },
            // **Note:** This function merges passed data with existing values
            withAdditionalLabelsMixin(additionalLabels): { gatewayApiResources+: { envoy+: { metrics+: { envoyGateway+: { serviceMonitor+: { additionalLabels+: additionalLabels } } } } } },
            // Default: `false`
            withEnabled(enabled): { gatewayApiResources+: { envoy+: { metrics+: { envoyGateway+: { serviceMonitor+: { enabled: enabled } } } } } },
            withEndpointConfig(endpointConfig): { gatewayApiResources+: { envoy+: { metrics+: { envoyGateway+: { serviceMonitor+: { endpointConfig: endpointConfig } } } } } },
            // **Note:** This function merges passed data with existing values
            withEndpointConfigMixin(endpointConfig): { gatewayApiResources+: { envoy+: { metrics+: { envoyGateway+: { serviceMonitor+: { endpointConfig+: endpointConfig } } } } } },
          },
          withServiceMonitor(serviceMonitor): { gatewayApiResources+: { envoy+: { metrics+: { envoyGateway+: { serviceMonitor: serviceMonitor } } } } },
          // **Note:** This function merges passed data with existing values
          withServiceMonitorMixin(serviceMonitor): { gatewayApiResources+: { envoy+: { metrics+: { envoyGateway+: { serviceMonitor+: serviceMonitor } } } } },
        },
        envoyProxy: {
          podMonitor: {
            withAdditionalLabels(additionalLabels): { gatewayApiResources+: { envoy+: { metrics+: { envoyProxy+: { podMonitor+: { additionalLabels: additionalLabels } } } } } },
            // **Note:** This function merges passed data with existing values
            withAdditionalLabelsMixin(additionalLabels): { gatewayApiResources+: { envoy+: { metrics+: { envoyProxy+: { podMonitor+: { additionalLabels+: additionalLabels } } } } } },
            // Default: `false`
            withEnabled(enabled): { gatewayApiResources+: { envoy+: { metrics+: { envoyProxy+: { podMonitor+: { enabled: enabled } } } } } },
            withEndpointConfig(endpointConfig): { gatewayApiResources+: { envoy+: { metrics+: { envoyProxy+: { podMonitor+: { endpointConfig: endpointConfig } } } } } },
            // **Note:** This function merges passed data with existing values
            withEndpointConfigMixin(endpointConfig): { gatewayApiResources+: { envoy+: { metrics+: { envoyProxy+: { podMonitor+: { endpointConfig+: endpointConfig } } } } } },
          },
          withPodMonitor(podMonitor): { gatewayApiResources+: { envoy+: { metrics+: { envoyProxy+: { podMonitor: podMonitor } } } } },
          // **Note:** This function merges passed data with existing values
          withPodMonitorMixin(podMonitor): { gatewayApiResources+: { envoy+: { metrics+: { envoyProxy+: { podMonitor+: podMonitor } } } } },
        },
        withEnvoyGateway(envoyGateway): { gatewayApiResources+: { envoy+: { metrics+: { envoyGateway: envoyGateway } } } },
        // **Note:** This function merges passed data with existing values
        withEnvoyGatewayMixin(envoyGateway): { gatewayApiResources+: { envoy+: { metrics+: { envoyGateway+: envoyGateway } } } },
        withEnvoyProxy(envoyProxy): { gatewayApiResources+: { envoy+: { metrics+: { envoyProxy: envoyProxy } } } },
        // **Note:** This function merges passed data with existing values
        withEnvoyProxyMixin(envoyProxy): { gatewayApiResources+: { envoy+: { metrics+: { envoyProxy+: envoyProxy } } } },
      },
      proxySpec: {
        provider: {
          kubernetes: {
            envoyDeployment: {
              pod: {
                annotations: {
                  // Default: `"/stats/prometheus"`
                  withGitlabComPrometheusPath(gitlabComPrometheusPath): { gatewayApiResources+: { envoy+: { proxySpec+: { provider+: { kubernetes+: { envoyDeployment+: { pod+: { annotations+: { 'gitlab.com/prometheus_path': gitlabComPrometheusPath } } } } } } } } },
                  // Default: `"19001"`
                  withGitlabComPrometheusPort(gitlabComPrometheusPort): { gatewayApiResources+: { envoy+: { proxySpec+: { provider+: { kubernetes+: { envoyDeployment+: { pod+: { annotations+: { 'gitlab.com/prometheus_port': gitlabComPrometheusPort } } } } } } } } },
                  // Default: `"true"`
                  withGitlabComPrometheusScrape(gitlabComPrometheusScrape): { gatewayApiResources+: { envoy+: { proxySpec+: { provider+: { kubernetes+: { envoyDeployment+: { pod+: { annotations+: { 'gitlab.com/prometheus_scrape': gitlabComPrometheusScrape } } } } } } } } },
                },
                withAnnotations(annotations): { gatewayApiResources+: { envoy+: { proxySpec+: { provider+: { kubernetes+: { envoyDeployment+: { pod+: { annotations: annotations } } } } } } } },
                // **Note:** This function merges passed data with existing values
                withAnnotationsMixin(annotations): { gatewayApiResources+: { envoy+: { proxySpec+: { provider+: { kubernetes+: { envoyDeployment+: { pod+: { annotations+: annotations } } } } } } } },
              },
              withPod(pod): { gatewayApiResources+: { envoy+: { proxySpec+: { provider+: { kubernetes+: { envoyDeployment+: { pod: pod } } } } } } },
              // **Note:** This function merges passed data with existing values
              withPodMixin(pod): { gatewayApiResources+: { envoy+: { proxySpec+: { provider+: { kubernetes+: { envoyDeployment+: { pod+: pod } } } } } } },
            },
            envoyService: {
              // Default: `"LoadBalancer"`
              withType(type): { gatewayApiResources+: { envoy+: { proxySpec+: { provider+: { kubernetes+: { envoyService+: { type: type } } } } } } },
            },
            withEnvoyDeployment(envoyDeployment): { gatewayApiResources+: { envoy+: { proxySpec+: { provider+: { kubernetes+: { envoyDeployment: envoyDeployment } } } } } },
            // **Note:** This function merges passed data with existing values
            withEnvoyDeploymentMixin(envoyDeployment): { gatewayApiResources+: { envoy+: { proxySpec+: { provider+: { kubernetes+: { envoyDeployment+: envoyDeployment } } } } } },
            withEnvoyService(envoyService): { gatewayApiResources+: { envoy+: { proxySpec+: { provider+: { kubernetes+: { envoyService: envoyService } } } } } },
            // **Note:** This function merges passed data with existing values
            withEnvoyServiceMixin(envoyService): { gatewayApiResources+: { envoy+: { proxySpec+: { provider+: { kubernetes+: { envoyService+: envoyService } } } } } },
          },
          withKubernetes(kubernetes): { gatewayApiResources+: { envoy+: { proxySpec+: { provider+: { kubernetes: kubernetes } } } } },
          // **Note:** This function merges passed data with existing values
          withKubernetesMixin(kubernetes): { gatewayApiResources+: { envoy+: { proxySpec+: { provider+: { kubernetes+: kubernetes } } } } },
          // Default: `"Kubernetes"`
          withType(type): { gatewayApiResources+: { envoy+: { proxySpec+: { provider+: { type: type } } } } },
        },
        // Give in-flight connections, such as long Git transfers, up to 240s to finish when an Envoy Proxy pod stops, matching the bundled NGINX Ingress `worker-shutdown-timeout`. Envoy Gateway's default is 60s. It sets the pod terminationGracePeriodSeconds to drainTimeout + 300s.
        shutdown: {
          // Default: `"240s"`
          withDrainTimeout(drainTimeout): { gatewayApiResources+: { envoy+: { proxySpec+: { shutdown+: { drainTimeout: drainTimeout } } } } },
        },
        withProvider(provider): { gatewayApiResources+: { envoy+: { proxySpec+: { provider: provider } } } },
        // **Note:** This function merges passed data with existing values
        withProviderMixin(provider): { gatewayApiResources+: { envoy+: { proxySpec+: { provider+: provider } } } },
        // Give in-flight connections, such as long Git transfers, up to 240s to finish when an Envoy Proxy pod stops, matching the bundled NGINX Ingress `worker-shutdown-timeout`. Envoy Gateway's default is 60s. It sets the pod terminationGracePeriodSeconds to drainTimeout + 300s.
        withShutdown(shutdown): { gatewayApiResources+: { envoy+: { proxySpec+: { shutdown: shutdown } } } },
        // Give in-flight connections, such as long Git transfers, up to 240s to finish when an Envoy Proxy pod stops, matching the bundled NGINX Ingress `worker-shutdown-timeout`. Envoy Gateway's default is 60s. It sets the pod terminationGracePeriodSeconds to drainTimeout + 300s.
        //
        // **Note:** This function merges passed data with existing values
        withShutdownMixin(shutdown): { gatewayApiResources+: { envoy+: { proxySpec+: { shutdown+: shutdown } } } },
      },
      // Gateway-wide ClientTrafficPolicy. Applies to every listener that no section-scoped policy covers, for example registry-web, pages-web and all listeners in HTTP-only mode. Strips the trailing dot from the Host header before route matching, as NGINX does: Gateway API hostnames cannot contain a trailing dot, so clients sending an absolute FQDN (`host.`) otherwise get a 404. Set `headers: null` to drop the default.
      withClientTrafficPolicySpec(clientTrafficPolicySpec): { gatewayApiResources+: { envoy+: { clientTrafficPolicySpec: clientTrafficPolicySpec } } },
      // Gateway-wide ClientTrafficPolicy. Applies to every listener that no section-scoped policy covers, for example registry-web, pages-web and all listeners in HTTP-only mode. Strips the trailing dot from the Host header before route matching, as NGINX does: Gateway API hostnames cannot contain a trailing dot, so clients sending an absolute FQDN (`host.`) otherwise get a 404. Set `headers: null` to drop the default.
      //
      // **Note:** This function merges passed data with existing values
      withClientTrafficPolicySpecMixin(clientTrafficPolicySpec): { gatewayApiResources+: { envoy+: { clientTrafficPolicySpec+: clientTrafficPolicySpec } } },
      withMetrics(metrics): { gatewayApiResources+: { envoy+: { metrics: metrics } } },
      // **Note:** This function merges passed data with existing values
      withMetricsMixin(metrics): { gatewayApiResources+: { envoy+: { metrics+: metrics } } },
      withProxySpec(proxySpec): { gatewayApiResources+: { envoy+: { proxySpec: proxySpec } } },
      // **Note:** This function merges passed data with existing values
      withProxySpecMixin(proxySpec): { gatewayApiResources+: { envoy+: { proxySpec+: proxySpec } } },
      withSecurityPolicySpec(securityPolicySpec): { gatewayApiResources+: { envoy+: { securityPolicySpec: securityPolicySpec } } },
      // **Note:** This function merges passed data with existing values
      withSecurityPolicySpecMixin(securityPolicySpec): { gatewayApiResources+: { envoy+: { securityPolicySpec+: securityPolicySpec } } },
    },
    gateway: {
      listeners: {
        aiGatewayGrpc: {
          tls: {
            // Helpers to construct a single item of `certificateRefs`.
            certificateRefs: {
              // Default: `"ai-gateway-grpc-tls"`
              withName(name): { name: name },
            },
            // Transforms each element using the function f.
            mapCertificateRefs(f): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-grpc'+: { tls+: { certificateRefs: std.map(f, super.certificateRefs) } } } } } },
            // Transforms the element whose `name` matches using transformFunc.
            mapCertificateRefsByName(name, transformFunc): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-grpc'+: { tls+: { certificateRefs: [if c.name == name then transformFunc(c) else c for c in super.certificateRefs] } } } } } },
            withCertificateRefs(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-grpc'+: { tls+: { certificateRefs: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // **Note:** This function appends passed data to existing values
            withCertificateRefsMixin(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-grpc'+: { tls+: { certificateRefs+: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // Default: `"Terminate"`
            withMode(mode): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-grpc'+: { tls+: { mode: mode } } } } } },
          },
          // Default: `""`
          withProtocol(protocol): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-grpc'+: { protocol: protocol } } } } },
          withTls(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-grpc'+: { tls: tls } } } } },
          // **Note:** This function merges passed data with existing values
          withTlsMixin(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-grpc'+: { tls+: tls } } } } },
        },
        aiGatewayWeb: {
          tls: {
            // Helpers to construct a single item of `certificateRefs`.
            certificateRefs: {
              // Default: `"ai-gateway-tls"`
              withName(name): { name: name },
            },
            // Transforms each element using the function f.
            mapCertificateRefs(f): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-web'+: { tls+: { certificateRefs: std.map(f, super.certificateRefs) } } } } } },
            // Transforms the element whose `name` matches using transformFunc.
            mapCertificateRefsByName(name, transformFunc): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-web'+: { tls+: { certificateRefs: [if c.name == name then transformFunc(c) else c for c in super.certificateRefs] } } } } } },
            withCertificateRefs(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-web'+: { tls+: { certificateRefs: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // **Note:** This function appends passed data to existing values
            withCertificateRefsMixin(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-web'+: { tls+: { certificateRefs+: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // Default: `"Terminate"`
            withMode(mode): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-web'+: { tls+: { mode: mode } } } } } },
          },
          // Default: `""`
          withProtocol(protocol): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-web'+: { protocol: protocol } } } } },
          withTls(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-web'+: { tls: tls } } } } },
          // **Note:** This function merges passed data with existing values
          withTlsMixin(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-web'+: { tls+: tls } } } } },
        },
        gitlabSmartcardWeb: {
          tls: {
            // Helpers to construct a single item of `certificateRefs`.
            certificateRefs: {
              // Default: `"gitlab-smartcard-tls"`
              withName(name): { name: name },
            },
            // Transforms each element using the function f.
            mapCertificateRefs(f): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-smartcard-web'+: { tls+: { certificateRefs: std.map(f, super.certificateRefs) } } } } } },
            // Transforms the element whose `name` matches using transformFunc.
            mapCertificateRefsByName(name, transformFunc): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-smartcard-web'+: { tls+: { certificateRefs: [if c.name == name then transformFunc(c) else c for c in super.certificateRefs] } } } } } },
            withCertificateRefs(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-smartcard-web'+: { tls+: { certificateRefs: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // **Note:** This function appends passed data to existing values
            withCertificateRefsMixin(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-smartcard-web'+: { tls+: { certificateRefs+: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // Default: `"Terminate"`
            withMode(mode): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-smartcard-web'+: { tls+: { mode: mode } } } } } },
          },
          // Default: `""`
          withProtocol(protocol): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-smartcard-web'+: { protocol: protocol } } } } },
          withTls(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-smartcard-web'+: { tls: tls } } } } },
          // **Note:** This function merges passed data with existing values
          withTlsMixin(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-smartcard-web'+: { tls+: tls } } } } },
        },
        gitlabSsh: {
          // Default: `"TCP"`
          withProtocol(protocol): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-ssh'+: { protocol: protocol } } } } },
        },
        gitlabWeb: {
          tls: {
            // Helpers to construct a single item of `certificateRefs`.
            certificateRefs: {
              // Default: `"gitlab-tls"`
              withName(name): { name: name },
            },
            // Transforms each element using the function f.
            mapCertificateRefs(f): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web'+: { tls+: { certificateRefs: std.map(f, super.certificateRefs) } } } } } },
            // Transforms the element whose `name` matches using transformFunc.
            mapCertificateRefsByName(name, transformFunc): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web'+: { tls+: { certificateRefs: [if c.name == name then transformFunc(c) else c for c in super.certificateRefs] } } } } } },
            withCertificateRefs(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web'+: { tls+: { certificateRefs: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // **Note:** This function appends passed data to existing values
            withCertificateRefsMixin(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web'+: { tls+: { certificateRefs+: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // Default: `"Terminate"`
            withMode(mode): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web'+: { tls+: { mode: mode } } } } } },
          },
          // Default: `""`
          withProtocol(protocol): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web'+: { protocol: protocol } } } } },
          withTls(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web'+: { tls: tls } } } } },
          // **Note:** This function merges passed data with existing values
          withTlsMixin(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web'+: { tls+: tls } } } } },
        },
        gitlabWebGeo: {
          tls: {
            // Helpers to construct a single item of `certificateRefs`.
            certificateRefs: {
              // Default: `"gitlab-web-geo-tls"`
              withName(name): { name: name },
            },
            // Transforms each element using the function f.
            mapCertificateRefs(f): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web-geo'+: { tls+: { certificateRefs: std.map(f, super.certificateRefs) } } } } } },
            // Transforms the element whose `name` matches using transformFunc.
            mapCertificateRefsByName(name, transformFunc): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web-geo'+: { tls+: { certificateRefs: [if c.name == name then transformFunc(c) else c for c in super.certificateRefs] } } } } } },
            withCertificateRefs(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web-geo'+: { tls+: { certificateRefs: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // **Note:** This function appends passed data to existing values
            withCertificateRefsMixin(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web-geo'+: { tls+: { certificateRefs+: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // Default: `"Terminate"`
            withMode(mode): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web-geo'+: { tls+: { mode: mode } } } } } },
          },
          // Default: `""`
          withProtocol(protocol): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web-geo'+: { protocol: protocol } } } } },
          withTls(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web-geo'+: { tls: tls } } } } },
          // **Note:** This function merges passed data with existing values
          withTlsMixin(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web-geo'+: { tls+: tls } } } } },
        },
        httpDefault: {
          // Default: `"HTTP"`
          withProtocol(protocol): { gatewayApiResources+: { gateway+: { listeners+: { 'http-default'+: { protocol: protocol } } } } },
        },
        kasWeb: {
          tls: {
            // Helpers to construct a single item of `certificateRefs`.
            certificateRefs: {
              // Default: `"kas-tls"`
              withName(name): { name: name },
            },
            // Transforms each element using the function f.
            mapCertificateRefs(f): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-web'+: { tls+: { certificateRefs: std.map(f, super.certificateRefs) } } } } } },
            // Transforms the element whose `name` matches using transformFunc.
            mapCertificateRefsByName(name, transformFunc): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-web'+: { tls+: { certificateRefs: [if c.name == name then transformFunc(c) else c for c in super.certificateRefs] } } } } } },
            withCertificateRefs(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-web'+: { tls+: { certificateRefs: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // **Note:** This function appends passed data to existing values
            withCertificateRefsMixin(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-web'+: { tls+: { certificateRefs+: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // Default: `"Terminate"`
            withMode(mode): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-web'+: { tls+: { mode: mode } } } } } },
          },
          // Default: `""`
          withProtocol(protocol): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-web'+: { protocol: protocol } } } } },
          withTls(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-web'+: { tls: tls } } } } },
          // **Note:** This function merges passed data with existing values
          withTlsMixin(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-web'+: { tls+: tls } } } } },
        },
        kasWorkspacesWeb: {
          tls: {
            // Helpers to construct a single item of `certificateRefs`.
            certificateRefs: {
              // Default: `"kas-workspaces-tls"`
              withName(name): { name: name },
            },
            // Transforms each element using the function f.
            mapCertificateRefs(f): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-workspaces-web'+: { tls+: { certificateRefs: std.map(f, super.certificateRefs) } } } } } },
            // Transforms the element whose `name` matches using transformFunc.
            mapCertificateRefsByName(name, transformFunc): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-workspaces-web'+: { tls+: { certificateRefs: [if c.name == name then transformFunc(c) else c for c in super.certificateRefs] } } } } } },
            withCertificateRefs(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-workspaces-web'+: { tls+: { certificateRefs: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // **Note:** This function appends passed data to existing values
            withCertificateRefsMixin(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-workspaces-web'+: { tls+: { certificateRefs+: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // Default: `"Terminate"`
            withMode(mode): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-workspaces-web'+: { tls+: { mode: mode } } } } } },
          },
          // Default: `""`
          withProtocol(protocol): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-workspaces-web'+: { protocol: protocol } } } } },
          withTls(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-workspaces-web'+: { tls: tls } } } } },
          // **Note:** This function merges passed data with existing values
          withTlsMixin(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-workspaces-web'+: { tls+: tls } } } } },
        },
        openbaoWeb: {
          tls: {
            // Helpers to construct a single item of `certificateRefs`.
            certificateRefs: {
              // Default: `"openbao-tls"`
              withName(name): { name: name },
            },
            // Transforms each element using the function f.
            mapCertificateRefs(f): { gatewayApiResources+: { gateway+: { listeners+: { 'openbao-web'+: { tls+: { certificateRefs: std.map(f, super.certificateRefs) } } } } } },
            // Transforms the element whose `name` matches using transformFunc.
            mapCertificateRefsByName(name, transformFunc): { gatewayApiResources+: { gateway+: { listeners+: { 'openbao-web'+: { tls+: { certificateRefs: [if c.name == name then transformFunc(c) else c for c in super.certificateRefs] } } } } } },
            withCertificateRefs(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'openbao-web'+: { tls+: { certificateRefs: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // **Note:** This function appends passed data to existing values
            withCertificateRefsMixin(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'openbao-web'+: { tls+: { certificateRefs+: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // Default: `"Terminate"`
            withMode(mode): { gatewayApiResources+: { gateway+: { listeners+: { 'openbao-web'+: { tls+: { mode: mode } } } } } },
          },
          // Default: `""`
          withProtocol(protocol): { gatewayApiResources+: { gateway+: { listeners+: { 'openbao-web'+: { protocol: protocol } } } } },
          withTls(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'openbao-web'+: { tls: tls } } } } },
          // **Note:** This function merges passed data with existing values
          withTlsMixin(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'openbao-web'+: { tls+: tls } } } } },
        },
        pagesWeb: {
          tls: {
            // Helpers to construct a single item of `certificateRefs`.
            certificateRefs: {
              // Default: `"pages-tls"`
              withName(name): { name: name },
            },
            // Transforms each element using the function f.
            mapCertificateRefs(f): { gatewayApiResources+: { gateway+: { listeners+: { 'pages-web'+: { tls+: { certificateRefs: std.map(f, super.certificateRefs) } } } } } },
            // Transforms the element whose `name` matches using transformFunc.
            mapCertificateRefsByName(name, transformFunc): { gatewayApiResources+: { gateway+: { listeners+: { 'pages-web'+: { tls+: { certificateRefs: [if c.name == name then transformFunc(c) else c for c in super.certificateRefs] } } } } } },
            withCertificateRefs(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'pages-web'+: { tls+: { certificateRefs: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // **Note:** This function appends passed data to existing values
            withCertificateRefsMixin(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'pages-web'+: { tls+: { certificateRefs+: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // Default: `"Terminate"`
            withMode(mode): { gatewayApiResources+: { gateway+: { listeners+: { 'pages-web'+: { tls+: { mode: mode } } } } } },
          },
          // Default: `""`
          withProtocol(protocol): { gatewayApiResources+: { gateway+: { listeners+: { 'pages-web'+: { protocol: protocol } } } } },
          withTls(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'pages-web'+: { tls: tls } } } } },
          // **Note:** This function merges passed data with existing values
          withTlsMixin(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'pages-web'+: { tls+: tls } } } } },
        },
        registryWeb: {
          tls: {
            // Helpers to construct a single item of `certificateRefs`.
            certificateRefs: {
              // Default: `"registry-tls"`
              withName(name): { name: name },
            },
            // Transforms each element using the function f.
            mapCertificateRefs(f): { gatewayApiResources+: { gateway+: { listeners+: { 'registry-web'+: { tls+: { certificateRefs: std.map(f, super.certificateRefs) } } } } } },
            // Transforms the element whose `name` matches using transformFunc.
            mapCertificateRefsByName(name, transformFunc): { gatewayApiResources+: { gateway+: { listeners+: { 'registry-web'+: { tls+: { certificateRefs: [if c.name == name then transformFunc(c) else c for c in super.certificateRefs] } } } } } },
            withCertificateRefs(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'registry-web'+: { tls+: { certificateRefs: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // **Note:** This function appends passed data to existing values
            withCertificateRefsMixin(certificateRefs): { gatewayApiResources+: { gateway+: { listeners+: { 'registry-web'+: { tls+: { certificateRefs+: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } } } },
            // Default: `"Terminate"`
            withMode(mode): { gatewayApiResources+: { gateway+: { listeners+: { 'registry-web'+: { tls+: { mode: mode } } } } } },
          },
          // Default: `""`
          withProtocol(protocol): { gatewayApiResources+: { gateway+: { listeners+: { 'registry-web'+: { protocol: protocol } } } } },
          withTls(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'registry-web'+: { tls: tls } } } } },
          // **Note:** This function merges passed data with existing values
          withTlsMixin(tls): { gatewayApiResources+: { gateway+: { listeners+: { 'registry-web'+: { tls+: tls } } } } },
        },
        withAiGatewayGrpc(aiGatewayGrpc): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-grpc': aiGatewayGrpc } } } },
        // **Note:** This function merges passed data with existing values
        withAiGatewayGrpcMixin(aiGatewayGrpc): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-grpc'+: aiGatewayGrpc } } } },
        withAiGatewayWeb(aiGatewayWeb): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-web': aiGatewayWeb } } } },
        // **Note:** This function merges passed data with existing values
        withAiGatewayWebMixin(aiGatewayWeb): { gatewayApiResources+: { gateway+: { listeners+: { 'ai-gateway-web'+: aiGatewayWeb } } } },
        withGitlabSmartcardWeb(gitlabSmartcardWeb): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-smartcard-web': gitlabSmartcardWeb } } } },
        // **Note:** This function merges passed data with existing values
        withGitlabSmartcardWebMixin(gitlabSmartcardWeb): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-smartcard-web'+: gitlabSmartcardWeb } } } },
        withGitlabSsh(gitlabSsh): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-ssh': gitlabSsh } } } },
        // **Note:** This function merges passed data with existing values
        withGitlabSshMixin(gitlabSsh): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-ssh'+: gitlabSsh } } } },
        withGitlabWeb(gitlabWeb): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web': gitlabWeb } } } },
        withGitlabWebGeo(gitlabWebGeo): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web-geo': gitlabWebGeo } } } },
        // **Note:** This function merges passed data with existing values
        withGitlabWebGeoMixin(gitlabWebGeo): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web-geo'+: gitlabWebGeo } } } },
        // **Note:** This function merges passed data with existing values
        withGitlabWebMixin(gitlabWeb): { gatewayApiResources+: { gateway+: { listeners+: { 'gitlab-web'+: gitlabWeb } } } },
        withHttpDefault(httpDefault): { gatewayApiResources+: { gateway+: { listeners+: { 'http-default': httpDefault } } } },
        // **Note:** This function merges passed data with existing values
        withHttpDefaultMixin(httpDefault): { gatewayApiResources+: { gateway+: { listeners+: { 'http-default'+: httpDefault } } } },
        withKasWeb(kasWeb): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-web': kasWeb } } } },
        // **Note:** This function merges passed data with existing values
        withKasWebMixin(kasWeb): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-web'+: kasWeb } } } },
        withKasWorkspacesWeb(kasWorkspacesWeb): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-workspaces-web': kasWorkspacesWeb } } } },
        // **Note:** This function merges passed data with existing values
        withKasWorkspacesWebMixin(kasWorkspacesWeb): { gatewayApiResources+: { gateway+: { listeners+: { 'kas-workspaces-web'+: kasWorkspacesWeb } } } },
        withOpenbaoWeb(openbaoWeb): { gatewayApiResources+: { gateway+: { listeners+: { 'openbao-web': openbaoWeb } } } },
        // **Note:** This function merges passed data with existing values
        withOpenbaoWebMixin(openbaoWeb): { gatewayApiResources+: { gateway+: { listeners+: { 'openbao-web'+: openbaoWeb } } } },
        withPagesWeb(pagesWeb): { gatewayApiResources+: { gateway+: { listeners+: { 'pages-web': pagesWeb } } } },
        // **Note:** This function merges passed data with existing values
        withPagesWebMixin(pagesWeb): { gatewayApiResources+: { gateway+: { listeners+: { 'pages-web'+: pagesWeb } } } },
        withRegistryWeb(registryWeb): { gatewayApiResources+: { gateway+: { listeners+: { 'registry-web': registryWeb } } } },
        // **Note:** This function merges passed data with existing values
        withRegistryWebMixin(registryWeb): { gatewayApiResources+: { gateway+: { listeners+: { 'registry-web'+: registryWeb } } } },
      },
      // Transforms each element using the function f.
      mapAddresses(f): { gatewayApiResources+: { gateway+: { addresses: std.map(f, super.addresses) } } },
      // Name of a single TLS Secret to serve from every HTTPS/TLS listener, replacing the per-listener certificateRefs below. Use this when one certificate (for example a wildcard) covers all hostnames. Leave empty to configure listeners individually.
      tls: {
        // Default: `""`
        withSecretName(secretName): { gatewayApiResources+: { gateway+: { tls+: { secretName: secretName } } } },
      },
      withAddresses(addresses): { gatewayApiResources+: { gateway+: { addresses: if std.isArray(v=addresses) then addresses else [addresses] } } },
      // **Note:** This function appends passed data to existing values
      withAddressesMixin(addresses): { gatewayApiResources+: { gateway+: { addresses+: if std.isArray(v=addresses) then addresses else [addresses] } } },
      withAnnotations(annotations): { gatewayApiResources+: { gateway+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { gatewayApiResources+: { gateway+: { annotations+: annotations } } },
      withInfrastructure(infrastructure): { gatewayApiResources+: { gateway+: { infrastructure: infrastructure } } },
      // **Note:** This function merges passed data with existing values
      withInfrastructureMixin(infrastructure): { gatewayApiResources+: { gateway+: { infrastructure+: infrastructure } } },
      withListeners(listeners): { gatewayApiResources+: { gateway+: { listeners: listeners } } },
      // **Note:** This function merges passed data with existing values
      withListenersMixin(listeners): { gatewayApiResources+: { gateway+: { listeners+: listeners } } },
      // Port for listeners that inherit `protocol`. Defaults to 443 for HTTPS, and to 80 for HTTP unless global.gatewayApi.externalTlsTermination is set, which defaults it to 443.
      withPort(port): { gatewayApiResources+: { gateway+: { port: port } } },
      // Default: `"HTTPS"`
      withProtocol(protocol): { gatewayApiResources+: { gateway+: { protocol: protocol } } },
      // Name of a single TLS Secret to serve from every HTTPS/TLS listener, replacing the per-listener certificateRefs below. Use this when one certificate (for example a wildcard) covers all hostnames. Leave empty to configure listeners individually.
      withTls(tls): { gatewayApiResources+: { gateway+: { tls: tls } } },
      // Name of a single TLS Secret to serve from every HTTPS/TLS listener, replacing the per-listener certificateRefs below. Use this when one certificate (for example a wildcard) covers all hostnames. Leave empty to configure listeners individually.
      //
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { gatewayApiResources+: { gateway+: { tls+: tls } } },
    },
    withClass(class): { gatewayApiResources+: { class: class } },
    // **Note:** This function merges passed data with existing values
    withClassMixin(class): { gatewayApiResources+: { class+: class } },
    withEnvoy(envoy): { gatewayApiResources+: { envoy: envoy } },
    // **Note:** This function merges passed data with existing values
    withEnvoyMixin(envoy): { gatewayApiResources+: { envoy+: envoy } },
    withGateway(gateway): { gatewayApiResources+: { gateway: gateway } },
    // **Note:** This function merges passed data with existing values
    withGatewayMixin(gateway): { gatewayApiResources+: { gateway+: gateway } },
  },
  // Settings for individual sub-charts under GitLab
  gitlab: {
    // https://docs.gitlab.com/charts/charts/gitlab/toolbox
    toolbox: {
      antiAffinityLabels: {
        matchLabels: {
          // Default: `"gitaly"`
          withApp(app): { gitlab+: { toolbox+: { antiAffinityLabels+: { matchLabels+: { app: app } } } } },
        },
        withMatchLabels(matchLabels): { gitlab+: { toolbox+: { antiAffinityLabels+: { matchLabels: matchLabels } } } },
        // **Note:** This function merges passed data with existing values
        withMatchLabelsMixin(matchLabels): { gitlab+: { toolbox+: { antiAffinityLabels+: { matchLabels+: matchLabels } } } },
      },
      withAntiAffinityLabels(antiAffinityLabels): { gitlab+: { toolbox+: { antiAffinityLabels: antiAffinityLabels } } },
      // **Note:** This function merges passed data with existing values
      withAntiAffinityLabelsMixin(antiAffinityLabels): { gitlab+: { toolbox+: { antiAffinityLabels+: antiAffinityLabels } } },
      // Default: `1`
      withReplicas(replicas): { gitlab+: { toolbox+: { replicas: replicas } } },
    },
    // https://docs.gitlab.com/charts/charts/gitlab/toolbox
    withToolbox(toolbox): { gitlab+: { toolbox: toolbox } },
    // https://docs.gitlab.com/charts/charts/gitlab/toolbox
    //
    // **Note:** This function merges passed data with existing values
    withToolboxMixin(toolbox): { gitlab+: { toolbox+: toolbox } },
  },
  // Installation & configuration of gitlab/gitlab-runner See dependencies in Chart.yaml for current version
  gitlabRunner: {
    podAnnotations: {
      // Default: `9252`
      withGitlabComPrometheusPort(gitlabComPrometheusPort): { 'gitlab-runner'+: { podAnnotations+: { 'gitlab.com/prometheus_port': gitlabComPrometheusPort } } },
      // Default: `"true"`
      withGitlabComPrometheusScrape(gitlabComPrometheusScrape): { 'gitlab-runner'+: { podAnnotations+: { 'gitlab.com/prometheus_scrape': gitlabComPrometheusScrape } } },
    },
    podSecurityContext: {
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { 'gitlab-runner'+: { podSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      withSeccompProfile(seccompProfile): { 'gitlab-runner'+: { podSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { 'gitlab-runner'+: { podSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    rbac: {
      // Default: `true`
      withCreate(create): { 'gitlab-runner'+: { rbac+: { create: create } } },
    },
    runners: {
      // Default: `"[[runners]]\n  [runners.kubernetes]\n  image = \"ubuntu:22.04\"\n"`
      withConfig(config): { 'gitlab-runner'+: { runners+: { config: config } } },
      // Default: `false`
      withLocked(locked): { 'gitlab-runner'+: { runners+: { locked: locked } } },
      // Set secret to an arbitrary value because the runner chart renders the gitlab-runner.secret template only if it is not empty. The parent/GitLab chart overrides the template to render the actual secret name.
      //
      // Default: `"nonempty"`
      withSecret(secret): { 'gitlab-runner'+: { runners+: { secret: secret } } },
    },
    // Default: `true`
    withInstall(install): { 'gitlab-runner'+: { install: install } },
    withPodAnnotations(podAnnotations): { 'gitlab-runner'+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { 'gitlab-runner'+: { podAnnotations+: podAnnotations } },
    withPodSecurityContext(podSecurityContext): { 'gitlab-runner'+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { 'gitlab-runner'+: { podSecurityContext+: podSecurityContext } },
    withRbac(rbac): { 'gitlab-runner'+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { 'gitlab-runner'+: { rbac+: rbac } },
    withRunners(runners): { 'gitlab-runner'+: { runners: runners } },
    // **Note:** This function merges passed data with existing values
    withRunnersMixin(runners): { 'gitlab-runner'+: { runners+: runners } },
  },
  // Installation & configuration of gitlab/gitlab-zoekt
  gitlabZoekt: {
    indexer: {
      internalApi: {
        // Default: `true`
        withEnabled(enabled): { 'gitlab-zoekt'+: { indexer+: { internalApi+: { enabled: enabled } } } },
        // Default: `"{{ include \"gitlab.zoekt.indexer.internalApi.gitlabUrl\" $ }}"`
        withGitlabUrl(gitlabUrl): { 'gitlab-zoekt'+: { indexer+: { internalApi+: { gitlabUrl: gitlabUrl } } } },
        // Default: `"{{ include \"gitlab.zoekt.indexer.internalApi.secretKey\" $ }}"`
        withSecretKey(secretKey): { 'gitlab-zoekt'+: { indexer+: { internalApi+: { secretKey: secretKey } } } },
        // Default: `"{{ include \"gitlab.zoekt.indexer.internalApi.secretName\" $ }}"`
        withSecretName(secretName): { 'gitlab-zoekt'+: { indexer+: { internalApi+: { secretName: secretName } } } },
      },
      withInternalApi(internalApi): { 'gitlab-zoekt'+: { indexer+: { internalApi: internalApi } } },
      // **Note:** This function merges passed data with existing values
      withInternalApiMixin(internalApi): { 'gitlab-zoekt'+: { indexer+: { internalApi+: internalApi } } },
    },
    withIndexer(indexer): { 'gitlab-zoekt'+: { indexer: indexer } },
    // **Note:** This function merges passed data with existing values
    withIndexerMixin(indexer): { 'gitlab-zoekt'+: { indexer+: indexer } },
    // Default: `false`
    withInstall(install): { 'gitlab-zoekt'+: { install: install } },
  },
  // The global properties are used to configure multiple charts at once. https://docs.gitlab.com/charts/charts/globals
  global: {
    affinity: {
      nodeAffinity: {
        // Transforms each element using the function f.
        mapValues(f): { global+: { affinity+: { nodeAffinity+: { values: std.map(f, super.values) } } } },
        // Default: `"topology.kubernetes.io/zone"`
        withKey(key): { global+: { affinity+: { nodeAffinity+: { key: key } } } },
        withValues(values): { global+: { affinity+: { nodeAffinity+: { values: if std.isArray(v=values) then values else [values] } } } },
        // **Note:** This function appends passed data to existing values
        withValuesMixin(values): { global+: { affinity+: { nodeAffinity+: { values+: if std.isArray(v=values) then values else [values] } } } },
      },
      podAntiAffinity: {
        // Default: `"kubernetes.io/hostname"`
        withTopologyKey(topologyKey): { global+: { affinity+: { podAntiAffinity+: { topologyKey: topologyKey } } } },
      },
      withNodeAffinity(nodeAffinity): { global+: { affinity+: { nodeAffinity: nodeAffinity } } },
      // **Note:** This function merges passed data with existing values
      withNodeAffinityMixin(nodeAffinity): { global+: { affinity+: { nodeAffinity+: nodeAffinity } } },
      withPodAntiAffinity(podAntiAffinity): { global+: { affinity+: { podAntiAffinity: podAntiAffinity } } },
      // **Note:** This function merges passed data with existing values
      withPodAntiAffinityMixin(podAntiAffinity): { global+: { affinity+: { podAntiAffinity+: podAntiAffinity } } },
    },
    // https://docs.gitlab.com/charts/charts/globals#configure-appconfig-settings Rails based portions of this chart share many settings
    appConfig: {
      agentPlanContent: {
        // Default: `"gitlab-agent-plan-content"`
        withBucket(bucket): { global+: { appConfig+: { agentPlanContent+: { bucket: bucket } } } },
        withConnection(connection): { global+: { appConfig+: { agentPlanContent+: { connection: connection } } } },
        // **Note:** This function merges passed data with existing values
        withConnectionMixin(connection): { global+: { appConfig+: { agentPlanContent+: { connection+: connection } } } },
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { agentPlanContent+: { enabled: enabled } } } },
      },
      // https://docs.gitlab.com/charts/charts/globals#outgoing-email Amazon SES Mailer settings
      amazonSesMailer: {
        secretAccessKey: {
          // Default: `"secret_access_key"`
          withKey(key): { global+: { appConfig+: { amazon_ses_mailer+: { secret_access_key+: { key: key } } } } },
          // Default: `""`
          withSecret(secret): { global+: { appConfig+: { amazon_ses_mailer+: { secret_access_key+: { secret: secret } } } } },
        },
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { amazon_ses_mailer+: { enabled: enabled } } } },
        // Default: `""`
        withRegion(region): { global+: { appConfig+: { amazon_ses_mailer+: { region: region } } } },
        withSecretAccessKey(secretAccessKey): { global+: { appConfig+: { amazon_ses_mailer+: { secret_access_key: secretAccessKey } } } },
        // **Note:** This function merges passed data with existing values
        withSecretAccessKeyMixin(secretAccessKey): { global+: { appConfig+: { amazon_ses_mailer+: { secret_access_key+: secretAccessKey } } } },
      },
      // Artifact Registry configuration Connection from GitLab Rails to the Artifact Registry service. The service token is shared with that service and is operator-supplied; the chart does not generate it. Optional for self-managed; GitLab.com enables it via its own deployment values.
      artifactRegistry: {
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { artifactRegistry+: { enabled: enabled } } } },
      },
      artifacts: {
        // Default: `"gitlab-artifacts"`
        withBucket(bucket): { global+: { appConfig+: { artifacts+: { bucket: bucket } } } },
        withConnection(connection): { global+: { appConfig+: { artifacts+: { connection: connection } } } },
        // **Note:** This function merges passed data with existing values
        withConnectionMixin(connection): { global+: { appConfig+: { artifacts+: { connection+: connection } } } },
        // Default: `true`
        withEnabled(enabled): { global+: { appConfig+: { artifacts+: { enabled: enabled } } } },
        // Default: `true`
        withProxyDownload(proxyDownload): { global+: { appConfig+: { artifacts+: { proxy_download: proxyDownload } } } },
      },
      backups: {
        // Default: `"gitlab-backups"`
        withBucket(bucket): { global+: { appConfig+: { backups+: { bucket: bucket } } } },
        // Default: `"tmp"`
        withTmpBucket(tmpBucket): { global+: { appConfig+: { backups+: { tmpBucket: tmpBucket } } } },
      },
      // Configure GitLab Cells. Cells is a GitLab internal-use experiment. https://docs.gitlab.com/administration/cells/
      cell: {
        database: {
          // Default: `false`
          withSkipSequenceAlteration(skipSequenceAlteration): { global+: { appConfig+: { cell+: { database+: { skipSequenceAlteration: skipSequenceAlteration } } } } },
        },
        topologyServiceClient: {
          // Topology Service gRPC endpoint to connect to, as "host:port".
          tls: {
            // Default: `false`
            withEnabled(enabled): { global+: { appConfig+: { cell+: { topologyServiceClient+: { tls+: { enabled: enabled } } } } } },
          },
          // Topology Service gRPC endpoint to connect to, as "host:port".
          withTls(tls): { global+: { appConfig+: { cell+: { topologyServiceClient+: { tls: tls } } } } },
          // Topology Service gRPC endpoint to connect to, as "host:port".
          //
          // **Note:** This function merges passed data with existing values
          withTlsMixin(tls): { global+: { appConfig+: { cell+: { topologyServiceClient+: { tls+: tls } } } } },
        },
        withDatabase(database): { global+: { appConfig+: { cell+: { database: database } } } },
        // **Note:** This function merges passed data with existing values
        withDatabaseMixin(database): { global+: { appConfig+: { cell+: { database+: database } } } },
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { cell+: { enabled: enabled } } } },
        withTopologyServiceClient(topologyServiceClient): { global+: { appConfig+: { cell+: { topologyServiceClient: topologyServiceClient } } } },
        // **Note:** This function merges passed data with existing values
        withTopologyServiceClientMixin(topologyServiceClient): { global+: { appConfig+: { cell+: { topologyServiceClient+: topologyServiceClient } } } },
      },
      ciCatalogBundles: {
        // Default: `"gitlab-ci-catalog-bundles"`
        withBucket(bucket): { global+: { appConfig+: { ciCatalogBundles+: { bucket: bucket } } } },
        withConnection(connection): { global+: { appConfig+: { ciCatalogBundles+: { connection: connection } } } },
        // **Note:** This function merges passed data with existing values
        withConnectionMixin(connection): { global+: { appConfig+: { ciCatalogBundles+: { connection+: connection } } } },
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { ciCatalogBundles+: { enabled: enabled } } } },
      },
      ciIdTokens: {
        // Default: `""`
        withIssuerUrl(issuerUrl): { global+: { appConfig+: { ciIdTokens+: { issuerUrl: issuerUrl } } } },
      },
      ciSecureFiles: {
        // Default: `"gitlab-ci-secure-files"`
        withBucket(bucket): { global+: { appConfig+: { ciSecureFiles+: { bucket: bucket } } } },
        withConnection(connection): { global+: { appConfig+: { ciSecureFiles+: { connection: connection } } } },
        // **Note:** This function merges passed data with existing values
        withConnectionMixin(connection): { global+: { appConfig+: { ciSecureFiles+: { connection+: connection } } } },
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { ciSecureFiles+: { enabled: enabled } } } },
      },
      // https://docs.gitlab.com/charts/charts/globals#content-security-policy
      contentSecurityPolicy: {
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { contentSecurityPolicy+: { enabled: enabled } } } },
        // Default: `true`
        withReportOnly(reportOnly): { global+: { appConfig+: { contentSecurityPolicy+: { report_only: reportOnly } } } },
      },
      defaultProjectsFeatures: {
        // Default: `true`
        withBuilds(builds): { global+: { appConfig+: { defaultProjectsFeatures+: { builds: builds } } } },
        // Default: `true`
        withIssues(issues): { global+: { appConfig+: { defaultProjectsFeatures+: { issues: issues } } } },
        // Default: `true`
        withMergeRequests(mergeRequests): { global+: { appConfig+: { defaultProjectsFeatures+: { mergeRequests: mergeRequests } } } },
        // Default: `true`
        withSnippets(snippets): { global+: { appConfig+: { defaultProjectsFeatures+: { snippets: snippets } } } },
        // Default: `true`
        withWiki(wiki): { global+: { appConfig+: { defaultProjectsFeatures+: { wiki: wiki } } } },
      },
      dependencyProxy: {
        // Default: `"gitlab-dependency-proxy"`
        withBucket(bucket): { global+: { appConfig+: { dependencyProxy+: { bucket: bucket } } } },
        withConnection(connection): { global+: { appConfig+: { dependencyProxy+: { connection: connection } } } },
        // **Note:** This function merges passed data with existing values
        withConnectionMixin(connection): { global+: { appConfig+: { dependencyProxy+: { connection+: connection } } } },
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { dependencyProxy+: { enabled: enabled } } } },
        // Default: `true`
        withProxyDownload(proxyDownload): { global+: { appConfig+: { dependencyProxy+: { proxy_download: proxyDownload } } } },
      },
      duoAuth: {
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { duoAuth+: { enabled: enabled } } } },
      },
      duoSessionCapsules: {
        // Default: `"gitlab-duo-session-capsules"`
        withBucket(bucket): { global+: { appConfig+: { duoSessionCapsules+: { bucket: bucket } } } },
        withConnection(connection): { global+: { appConfig+: { duoSessionCapsules+: { connection: connection } } } },
        // **Note:** This function merges passed data with existing values
        withConnectionMixin(connection): { global+: { appConfig+: { duoSessionCapsules+: { connection+: connection } } } },
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { duoSessionCapsules+: { enabled: enabled } } } },
      },
      externalDiffs: {
        // Default: `"gitlab-mr-diffs"`
        withBucket(bucket): { global+: { appConfig+: { externalDiffs+: { bucket: bucket } } } },
        withConnection(connection): { global+: { appConfig+: { externalDiffs+: { connection: connection } } } },
        // **Note:** This function merges passed data with existing values
        withConnectionMixin(connection): { global+: { appConfig+: { externalDiffs+: { connection+: connection } } } },
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { externalDiffs+: { enabled: enabled } } } },
        // Default: `true`
        withProxyDownload(proxyDownload): { global+: { appConfig+: { externalDiffs+: { proxy_download: proxyDownload } } } },
        withWhen(when): { global+: { appConfig+: { externalDiffs+: { when: when } } } },
      },
      // https://docs.gitlab.com/charts/charts/globals#hooking-analytics-services-to-the-gitlab-instance
      extra: {
        withBizible(bizible): { global+: { appConfig+: { extra+: { bizible: bizible } } } },
        withGoogleAnalyticsId(googleAnalyticsId): { global+: { appConfig+: { extra+: { googleAnalyticsId: googleAnalyticsId } } } },
        withGoogleTagManagerNonceId(googleTagManagerNonceId): { global+: { appConfig+: { extra+: { googleTagManagerNonceId: googleTagManagerNonceId } } } },
        withMatomoDisableCookies(matomoDisableCookies): { global+: { appConfig+: { extra+: { matomoDisableCookies: matomoDisableCookies } } } },
        withMatomoSiteId(matomoSiteId): { global+: { appConfig+: { extra+: { matomoSiteId: matomoSiteId } } } },
        withMatomoUrl(matomoUrl): { global+: { appConfig+: { extra+: { matomoUrl: matomoUrl } } } },
        withOneTrustId(oneTrustId): { global+: { appConfig+: { extra+: { oneTrustId: oneTrustId } } } },
      },
      gitlabDocs: {
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { gitlab_docs+: { enabled: enabled } } } },
        // Default: `""`
        withHost(host): { global+: { appConfig+: { gitlab_docs+: { host: host } } } },
      },
      // https://docs.gitlab.com/charts/charts/globals#gravatarlibravatar-settings
      gravatar: {
        withPlainUrl(plainUrl): { global+: { appConfig+: { gravatar+: { plainUrl: plainUrl } } } },
        withSslUrl(sslUrl): { global+: { appConfig+: { gravatar+: { sslUrl: sslUrl } } } },
      },
      // IAM-Auth service configuration Shared secret for authenticating calls from GitLab Rails to the iam-auth service
      iamAuthService: {
        // Eventually this will be mandatory
        //
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { iamAuthService+: { enabled: enabled } } } },
      },
      // IAM Data Access service configuration Shared secret for authenticating calls from GitLab Rails to the iam-data-access service. Optional for self-managed; GitLab.com enables it via its own deployment values.
      iamDataAccessService: {
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { iamDataAccessService+: { enabled: enabled } } } },
      },
      // https://docs.gitlab.com/charts/installation/command-line-options/#incoming-email-configuration https://docs.gitlab.com/charts/charts/gitlab/mailroom/#incoming-email
      incomingEmail: {
        clientSecret: {
          // Default: `"secret"`
          withKey(key): { global+: { appConfig+: { incomingEmail+: { clientSecret+: { key: key } } } } },
        },
        logger: {
          // Default: `"/dev/stdout"`
          withLogPath(logPath): { global+: { appConfig+: { incomingEmail+: { logger+: { logPath: logPath } } } } },
        },
        password: {
          // Default: `"password"`
          withKey(key): { global+: { appConfig+: { incomingEmail+: { password+: { key: key } } } } },
          // Default: `""`
          withSecret(secret): { global+: { appConfig+: { incomingEmail+: { password+: { secret: secret } } } } },
        },
        // PEM public keys, as fields of one secret, that verify asymmetric (ES256) mailroom JWTs alongside authToken. Leave empty to accept only authToken.
        publicKeyFiles: {
          // Transforms each element using the function f.
          mapKeys(f): { global+: { appConfig+: { incomingEmail+: { publicKeyFiles+: { keys: std.map(f, super.keys) } } } } },
          withKeys(keys): { global+: { appConfig+: { incomingEmail+: { publicKeyFiles+: { keys: if std.isArray(v=keys) then keys else [keys] } } } } },
          // **Note:** This function appends passed data to existing values
          withKeysMixin(keys): { global+: { appConfig+: { incomingEmail+: { publicKeyFiles+: { keys+: if std.isArray(v=keys) then keys else [keys] } } } } },
          // Default: `""`
          withSecret(secret): { global+: { appConfig+: { incomingEmail+: { publicKeyFiles+: { secret: secret } } } } },
        },
        // Default: `""`
        withAddress(address): { global+: { appConfig+: { incomingEmail+: { address: address } } } },
        withAuthToken(authToken): { global+: { appConfig+: { incomingEmail+: { authToken: authToken } } } },
        // **Note:** This function merges passed data with existing values
        withAuthTokenMixin(authToken): { global+: { appConfig+: { incomingEmail+: { authToken+: authToken } } } },
        withClientSecret(clientSecret): { global+: { appConfig+: { incomingEmail+: { clientSecret: clientSecret } } } },
        // **Note:** This function merges passed data with existing values
        withClientSecretMixin(clientSecret): { global+: { appConfig+: { incomingEmail+: { clientSecret+: clientSecret } } } },
        // Default: `true`
        withDeleteAfterDelivery(deleteAfterDelivery): { global+: { appConfig+: { incomingEmail+: { deleteAfterDelivery: deleteAfterDelivery } } } },
        // Default: `"webhook"`
        withDeliveryMethod(deliveryMethod): { global+: { appConfig+: { incomingEmail+: { deliveryMethod: deliveryMethod } } } },
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { incomingEmail+: { enabled: enabled } } } },
        // Default: `false`
        withExpungeDeleted(expungeDeleted): { global+: { appConfig+: { incomingEmail+: { expungeDeleted: expungeDeleted } } } },
        // Default: `"imap.gmail.com"`
        withHost(host): { global+: { appConfig+: { incomingEmail+: { host: host } } } },
        // Default: `60`
        withIdleTimeout(idleTimeout): { global+: { appConfig+: { incomingEmail+: { idleTimeout: idleTimeout } } } },
        // Default: `"imap"`
        withInboxMethod(inboxMethod): { global+: { appConfig+: { incomingEmail+: { inboxMethod: inboxMethod } } } },
        withLogger(logger): { global+: { appConfig+: { incomingEmail+: { logger: logger } } } },
        // **Note:** This function merges passed data with existing values
        withLoggerMixin(logger): { global+: { appConfig+: { incomingEmail+: { logger+: logger } } } },
        // Default: `"inbox"`
        withMailbox(mailbox): { global+: { appConfig+: { incomingEmail+: { mailbox: mailbox } } } },
        withPassword(password): { global+: { appConfig+: { incomingEmail+: { password: password } } } },
        // **Note:** This function merges passed data with existing values
        withPasswordMixin(password): { global+: { appConfig+: { incomingEmail+: { password+: password } } } },
        // Default: `60`
        withPollInterval(pollInterval): { global+: { appConfig+: { incomingEmail+: { pollInterval: pollInterval } } } },
        // Default: `993`
        withPort(port): { global+: { appConfig+: { incomingEmail+: { port: port } } } },
        // PEM public keys, as fields of one secret, that verify asymmetric (ES256) mailroom JWTs alongside authToken. Leave empty to accept only authToken.
        withPublicKeyFiles(publicKeyFiles): { global+: { appConfig+: { incomingEmail+: { publicKeyFiles: publicKeyFiles } } } },
        // PEM public keys, as fields of one secret, that verify asymmetric (ES256) mailroom JWTs alongside authToken. Leave empty to accept only authToken.
        //
        // **Note:** This function merges passed data with existing values
        withPublicKeyFilesMixin(publicKeyFiles): { global+: { appConfig+: { incomingEmail+: { publicKeyFiles+: publicKeyFiles } } } },
        // Default: `true`
        withSsl(ssl): { global+: { appConfig+: { incomingEmail+: { ssl: ssl } } } },
        // Default: `false`
        withStartTls(startTls): { global+: { appConfig+: { incomingEmail+: { startTls: startTls } } } },
        // Default: `""`
        withUser(user): { global+: { appConfig+: { incomingEmail+: { user: user } } } },
      },
      // https://docs.gitlab.com/charts/charts/globals#kerberos
      kerberos: {
        dedicatedPort: {
          // Default: `false`
          withEnabled(enabled): { global+: { appConfig+: { kerberos+: { dedicatedPort+: { enabled: enabled } } } } },
          // Default: `true`
          withHttps(https): { global+: { appConfig+: { kerberos+: { dedicatedPort+: { https: https } } } } },
          // Default: `8443`
          withPort(port): { global+: { appConfig+: { kerberos+: { dedicatedPort+: { port: port } } } } },
        },
        keytab: {
          // Default: `"keytab"`
          withKey(key): { global+: { appConfig+: { kerberos+: { keytab+: { key: key } } } } },
        },
        // Transforms each element using the function f.
        mapSimpleLdapLinkingAllowedRealms(f): { global+: { appConfig+: { kerberos+: { simpleLdapLinkingAllowedRealms: std.map(f, super.simpleLdapLinkingAllowedRealms) } } } },
        withDedicatedPort(dedicatedPort): { global+: { appConfig+: { kerberos+: { dedicatedPort: dedicatedPort } } } },
        // **Note:** This function merges passed data with existing values
        withDedicatedPortMixin(dedicatedPort): { global+: { appConfig+: { kerberos+: { dedicatedPort+: dedicatedPort } } } },
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { kerberos+: { enabled: enabled } } } },
        withKeytab(keytab): { global+: { appConfig+: { kerberos+: { keytab: keytab } } } },
        // **Note:** This function merges passed data with existing values
        withKeytabMixin(keytab): { global+: { appConfig+: { kerberos+: { keytab+: keytab } } } },
        // Default: `""`
        withKrb5Config(krb5Config): { global+: { appConfig+: { kerberos+: { krb5Config: krb5Config } } } },
        // Default: `""`
        withServicePrincipalName(servicePrincipalName): { global+: { appConfig+: { kerberos+: { servicePrincipalName: servicePrincipalName } } } },
        withSimpleLdapLinkingAllowedRealms(simpleLdapLinkingAllowedRealms): { global+: { appConfig+: { kerberos+: { simpleLdapLinkingAllowedRealms: if std.isArray(v=simpleLdapLinkingAllowedRealms) then simpleLdapLinkingAllowedRealms else [simpleLdapLinkingAllowedRealms] } } } },
        // **Note:** This function appends passed data to existing values
        withSimpleLdapLinkingAllowedRealmsMixin(simpleLdapLinkingAllowedRealms): { global+: { appConfig+: { kerberos+: { simpleLdapLinkingAllowedRealms+: if std.isArray(v=simpleLdapLinkingAllowedRealms) then simpleLdapLinkingAllowedRealms else [simpleLdapLinkingAllowedRealms] } } } },
      },
      // https://docs.gitlab.com/charts/charts/globals#ldap
      ldap: {
        // prevent the use of LDAP for sign-in via web.
        //
        // Default: `false`
        withPreventSignin(preventSignin): { global+: { appConfig+: { ldap+: { preventSignin: preventSignin } } } },
        withServers(servers): { global+: { appConfig+: { ldap+: { servers: servers } } } },
        // **Note:** This function merges passed data with existing values
        withServersMixin(servers): { global+: { appConfig+: { ldap+: { servers+: servers } } } },
      },
      lfs: {
        // Default: `"git-lfs"`
        withBucket(bucket): { global+: { appConfig+: { lfs+: { bucket: bucket } } } },
        withConnection(connection): { global+: { appConfig+: { lfs+: { connection: connection } } } },
        // **Note:** This function merges passed data with existing values
        withConnectionMixin(connection): { global+: { appConfig+: { lfs+: { connection+: connection } } } },
        // Default: `true`
        withEnabled(enabled): { global+: { appConfig+: { lfs+: { enabled: enabled } } } },
        // Default: `true`
        withProxyDownload(proxyDownload): { global+: { appConfig+: { lfs+: { proxy_download: proxyDownload } } } },
      },
      // Transforms each element using the function f.
      mapActionCableAllowedOrigins(f): { global+: { appConfig+: { actionCableAllowedOrigins: std.map(f, super.actionCableAllowedOrigins) } } },
      // https://docs.gitlab.com/charts/charts/globals#outgoing-email Microsoft Graph Mailer settings
      microsoftGraphMailer: {
        clientSecret: {
          // Default: `"secret"`
          withKey(key): { global+: { appConfig+: { microsoft_graph_mailer+: { client_secret+: { key: key } } } } },
          // Default: `""`
          withSecret(secret): { global+: { appConfig+: { microsoft_graph_mailer+: { client_secret+: { secret: secret } } } } },
        },
        // Default: `"https://login.microsoftonline.com"`
        withAzureAdEndpoint(azureAdEndpoint): { global+: { appConfig+: { microsoft_graph_mailer+: { azure_ad_endpoint: azureAdEndpoint } } } },
        // Default: `""`
        withClientId(clientId): { global+: { appConfig+: { microsoft_graph_mailer+: { client_id: clientId } } } },
        withClientSecret(clientSecret): { global+: { appConfig+: { microsoft_graph_mailer+: { client_secret: clientSecret } } } },
        // **Note:** This function merges passed data with existing values
        withClientSecretMixin(clientSecret): { global+: { appConfig+: { microsoft_graph_mailer+: { client_secret+: clientSecret } } } },
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { microsoft_graph_mailer+: { enabled: enabled } } } },
        // Default: `"https://graph.microsoft.com"`
        withGraphEndpoint(graphEndpoint): { global+: { appConfig+: { microsoft_graph_mailer+: { graph_endpoint: graphEndpoint } } } },
        // Default: `""`
        withTenant(tenant): { global+: { appConfig+: { microsoft_graph_mailer+: { tenant: tenant } } } },
        // Default: `""`
        withUserId(userId): { global+: { appConfig+: { microsoft_graph_mailer+: { user_id: userId } } } },
      },
      // https://docs.gitlab.com/charts/charts/globals#mobile-push-notification-settings
      mobilePush: {
        apns: {
          authKey: {
            // Default: `"auth_key"`
            withKey(key): { global+: { appConfig+: { mobilePush+: { apns+: { authKey+: { key: key } } } } } },
          },
          withAuthKey(authKey): { global+: { appConfig+: { mobilePush+: { apns+: { authKey: authKey } } } } },
          // **Note:** This function merges passed data with existing values
          withAuthKeyMixin(authKey): { global+: { appConfig+: { mobilePush+: { apns+: { authKey+: authKey } } } } },
          // Default: `""`
          withKeyId(keyId): { global+: { appConfig+: { mobilePush+: { apns+: { keyId: keyId } } } } },
          // Default: `""`
          withTeamId(teamId): { global+: { appConfig+: { mobilePush+: { apns+: { teamId: teamId } } } } },
          // Default: `""`
          withTopic(topic): { global+: { appConfig+: { mobilePush+: { apns+: { topic: topic } } } } },
        },
        withApns(apns): { global+: { appConfig+: { mobilePush+: { apns: apns } } } },
        // **Note:** This function merges passed data with existing values
        withApnsMixin(apns): { global+: { appConfig+: { mobilePush+: { apns+: apns } } } },
      },
      // NATS (JetStream messaging, used for audit event streaming). An empty (or absent) `servers` list means NATS is not configured; audit event streaming then falls back to the Sidekiq delivery path.
      nats: {
        // Transforms each element using the function f.
        mapServers(f): { global+: { appConfig+: { nats+: { servers: std.map(f, super.servers) } } } },
        // Because verify_and_map maps each certificate's CN to a distinct NATS user, each Rails component (webservice, sidekiq, toolbox) typically needs its own client certificate. The `secret` below is a shared fallback; override it per component via `<component>.nats.tls.secret`.
        tls: {
          // Default: `false`
          withEnabled(enabled): { global+: { appConfig+: { nats+: { tls+: { enabled: enabled } } } } },
        },
        withServers(servers): { global+: { appConfig+: { nats+: { servers: if std.isArray(v=servers) then servers else [servers] } } } },
        // **Note:** This function appends passed data to existing values
        withServersMixin(servers): { global+: { appConfig+: { nats+: { servers+: if std.isArray(v=servers) then servers else [servers] } } } },
        // Because verify_and_map maps each certificate's CN to a distinct NATS user, each Rails component (webservice, sidekiq, toolbox) typically needs its own client certificate. The `secret` below is a shared fallback; override it per component via `<component>.nats.tls.secret`.
        withTls(tls): { global+: { appConfig+: { nats+: { tls: tls } } } },
        // Because verify_and_map maps each certificate's CN to a distinct NATS user, each Rails component (webservice, sidekiq, toolbox) typically needs its own client certificate. The `secret` below is a shared fallback; override it per component via `<component>.nats.tls.secret`.
        //
        // **Note:** This function merges passed data with existing values
        withTlsMixin(tls): { global+: { appConfig+: { nats+: { tls+: tls } } } },
      },
      // https://docs.gitlab.com/charts/charts/globals#lfs-artifacts-uploads-packages-external-mr-diffs-and-dependency-proxy
      objectStore: {
        // Transforms each element using the function f.
        mapAllowedDownloadModes(f): { global+: { appConfig+: { object_store+: { allowed_download_modes: std.map(f, super.allowed_download_modes) } } } },
        withAllowedDownloadModes(allowedDownloadModes): { global+: { appConfig+: { object_store+: { allowed_download_modes: if std.isArray(v=allowedDownloadModes) then allowedDownloadModes else [allowedDownloadModes] } } } },
        // **Note:** This function appends passed data to existing values
        withAllowedDownloadModesMixin(allowedDownloadModes): { global+: { appConfig+: { object_store+: { allowed_download_modes+: if std.isArray(v=allowedDownloadModes) then allowedDownloadModes else [allowedDownloadModes] } } } },
        // server_side_encryption_kms_key_id
        withConnection(connection): { global+: { appConfig+: { object_store+: { connection: connection } } } },
        // server_side_encryption_kms_key_id
        //
        // **Note:** This function merges passed data with existing values
        withConnectionMixin(connection): { global+: { appConfig+: { object_store+: { connection+: connection } } } },
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { object_store+: { enabled: enabled } } } },
        // Default: `true`
        withProxyDownload(proxyDownload): { global+: { appConfig+: { object_store+: { proxy_download: proxyDownload } } } },
        withStorageOptions(storageOptions): { global+: { appConfig+: { object_store+: { storage_options: storageOptions } } } },
        // **Note:** This function merges passed data with existing values
        withStorageOptionsMixin(storageOptions): { global+: { appConfig+: { object_store+: { storage_options+: storageOptions } } } },
      },
      oidcProvider: {
        // Default: `120`
        withOpenidIdTokenExpireInSeconds(openidIdTokenExpireInSeconds): { global+: { appConfig+: { oidcProvider+: { openidIdTokenExpireInSeconds: openidIdTokenExpireInSeconds } } } },
      },
      // https://docs.gitlab.com/charts/charts/globals#omniauth
      omniauth: {
        // Transforms each element using the function f.
        mapAllowBypassTwoFactor(f): { global+: { appConfig+: { omniauth+: { allowBypassTwoFactor: std.map(f, super.allowBypassTwoFactor) } } } },
        // Transforms each element using the function f.
        mapAllowSingleSignOn(f): { global+: { appConfig+: { omniauth+: { allowSingleSignOn: std.map(f, super.allowSingleSignOn) } } } },
        // Transforms each element using the function f.
        mapAutoLinkUser(f): { global+: { appConfig+: { omniauth+: { autoLinkUser: std.map(f, super.autoLinkUser) } } } },
        // Transforms each element using the function f.
        mapExternalProviders(f): { global+: { appConfig+: { omniauth+: { externalProviders: std.map(f, super.externalProviders) } } } },
        // Transforms each element using the function f.
        mapProviders(f): { global+: { appConfig+: { omniauth+: { providers: std.map(f, super.providers) } } } },
        // Transforms each element using the function f.
        mapSyncProfileAttributes(f): { global+: { appConfig+: { omniauth+: { syncProfileAttributes: std.map(f, super.syncProfileAttributes) } } } },
        // Transforms each element using the function f.
        mapSyncProfileFromProvider(f): { global+: { appConfig+: { omniauth+: { syncProfileFromProvider: std.map(f, super.syncProfileFromProvider) } } } },
        withAllowBypassTwoFactor(allowBypassTwoFactor): { global+: { appConfig+: { omniauth+: { allowBypassTwoFactor: if std.isArray(v=allowBypassTwoFactor) then allowBypassTwoFactor else [allowBypassTwoFactor] } } } },
        // **Note:** This function appends passed data to existing values
        withAllowBypassTwoFactorMixin(allowBypassTwoFactor): { global+: { appConfig+: { omniauth+: { allowBypassTwoFactor+: if std.isArray(v=allowBypassTwoFactor) then allowBypassTwoFactor else [allowBypassTwoFactor] } } } },
        withAllowSingleSignOn(allowSingleSignOn): { global+: { appConfig+: { omniauth+: { allowSingleSignOn: if std.isArray(v=allowSingleSignOn) then allowSingleSignOn else [allowSingleSignOn] } } } },
        // **Note:** This function appends passed data to existing values
        withAllowSingleSignOnMixin(allowSingleSignOn): { global+: { appConfig+: { omniauth+: { allowSingleSignOn+: if std.isArray(v=allowSingleSignOn) then allowSingleSignOn else [allowSingleSignOn] } } } },
        // Default: `false`
        withAutoLinkLdapUser(autoLinkLdapUser): { global+: { appConfig+: { omniauth+: { autoLinkLdapUser: autoLinkLdapUser } } } },
        // Default: `false`
        withAutoLinkSamlUser(autoLinkSamlUser): { global+: { appConfig+: { omniauth+: { autoLinkSamlUser: autoLinkSamlUser } } } },
        withAutoLinkUser(autoLinkUser): { global+: { appConfig+: { omniauth+: { autoLinkUser: if std.isArray(v=autoLinkUser) then autoLinkUser else [autoLinkUser] } } } },
        // **Note:** This function appends passed data to existing values
        withAutoLinkUserMixin(autoLinkUser): { global+: { appConfig+: { omniauth+: { autoLinkUser+: if std.isArray(v=autoLinkUser) then autoLinkUser else [autoLinkUser] } } } },
        withAutoSignInWithProvider(autoSignInWithProvider): { global+: { appConfig+: { omniauth+: { autoSignInWithProvider: autoSignInWithProvider } } } },
        // Default: `true`
        withBlockAutoCreatedUsers(blockAutoCreatedUsers): { global+: { appConfig+: { omniauth+: { blockAutoCreatedUsers: blockAutoCreatedUsers } } } },
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { omniauth+: { enabled: enabled } } } },
        withExternalProviders(externalProviders): { global+: { appConfig+: { omniauth+: { externalProviders: if std.isArray(v=externalProviders) then externalProviders else [externalProviders] } } } },
        // **Note:** This function appends passed data to existing values
        withExternalProvidersMixin(externalProviders): { global+: { appConfig+: { omniauth+: { externalProviders+: if std.isArray(v=externalProviders) then externalProviders else [externalProviders] } } } },
        withProviders(providers): { global+: { appConfig+: { omniauth+: { providers: if std.isArray(v=providers) then providers else [providers] } } } },
        // **Note:** This function appends passed data to existing values
        withProvidersMixin(providers): { global+: { appConfig+: { omniauth+: { providers+: if std.isArray(v=providers) then providers else [providers] } } } },
        withSyncProfileAttributes(syncProfileAttributes): { global+: { appConfig+: { omniauth+: { syncProfileAttributes: if std.isArray(v=syncProfileAttributes) then syncProfileAttributes else [syncProfileAttributes] } } } },
        // **Note:** This function appends passed data to existing values
        withSyncProfileAttributesMixin(syncProfileAttributes): { global+: { appConfig+: { omniauth+: { syncProfileAttributes+: if std.isArray(v=syncProfileAttributes) then syncProfileAttributes else [syncProfileAttributes] } } } },
        withSyncProfileFromProvider(syncProfileFromProvider): { global+: { appConfig+: { omniauth+: { syncProfileFromProvider: if std.isArray(v=syncProfileFromProvider) then syncProfileFromProvider else [syncProfileFromProvider] } } } },
        // **Note:** This function appends passed data to existing values
        withSyncProfileFromProviderMixin(syncProfileFromProvider): { global+: { appConfig+: { omniauth+: { syncProfileFromProvider+: if std.isArray(v=syncProfileFromProvider) then syncProfileFromProvider else [syncProfileFromProvider] } } } },
      },
      // Org Mover internal API (GitLab Cells). Consumed by webservice only. https://docs.gitlab.com/charts/development/cells/org_mover/
      orgMover: {
        // Transforms each element using the function f.
        mapPublicKeys(f): { global+: { appConfig+: { orgMover+: { publicKeys: std.map(f, super.publicKeys) } } } },
        // ES256 public keys only: Rails refuses to load private keys. Use more than one entry to rotate keys without downtime.
        withPublicKeys(publicKeys): { global+: { appConfig+: { orgMover+: { publicKeys: if std.isArray(v=publicKeys) then publicKeys else [publicKeys] } } } },
        // ES256 public keys only: Rails refuses to load private keys. Use more than one entry to rotate keys without downtime.
        //
        // **Note:** This function appends passed data to existing values
        withPublicKeysMixin(publicKeys): { global+: { appConfig+: { orgMover+: { publicKeys+: if std.isArray(v=publicKeys) then publicKeys else [publicKeys] } } } },
      },
      packages: {
        // Default: `"gitlab-packages"`
        withBucket(bucket): { global+: { appConfig+: { packages+: { bucket: bucket } } } },
        withConnection(connection): { global+: { appConfig+: { packages+: { connection: connection } } } },
        // **Note:** This function merges passed data with existing values
        withConnectionMixin(connection): { global+: { appConfig+: { packages+: { connection+: connection } } } },
        // Default: `true`
        withEnabled(enabled): { global+: { appConfig+: { packages+: { enabled: enabled } } } },
        // Default: `true`
        withProxyDownload(proxyDownload): { global+: { appConfig+: { packages+: { proxy_download: proxyDownload } } } },
      },
      // https://docs.gitlab.com/charts/charts/globals#configure-appconfig-settings
      sentry: {
        withClientsideDsn(clientsideDsn): { global+: { appConfig+: { sentry+: { clientside_dsn: clientsideDsn } } } },
        withDsn(dsn): { global+: { appConfig+: { sentry+: { dsn: dsn } } } },
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { sentry+: { enabled: enabled } } } },
        withEnvironment(environment): { global+: { appConfig+: { sentry+: { environment: environment } } } },
      },
      // https://docs.gitlab.com/charts/charts/gitlab/mailroom/#service-desk-email
      serviceDeskEmail: {
        clientSecret: {
          // Default: `"secret"`
          withKey(key): { global+: { appConfig+: { serviceDeskEmail+: { clientSecret+: { key: key } } } } },
        },
        logger: {
          // Default: `"/dev/stdout"`
          withLogPath(logPath): { global+: { appConfig+: { serviceDeskEmail+: { logger+: { logPath: logPath } } } } },
        },
        password: {
          // Default: `"password"`
          withKey(key): { global+: { appConfig+: { serviceDeskEmail+: { password+: { key: key } } } } },
          // Default: `""`
          withSecret(secret): { global+: { appConfig+: { serviceDeskEmail+: { password+: { secret: secret } } } } },
        },
        publicKeyFiles: {
          // Transforms each element using the function f.
          mapKeys(f): { global+: { appConfig+: { serviceDeskEmail+: { publicKeyFiles+: { keys: std.map(f, super.keys) } } } } },
          withKeys(keys): { global+: { appConfig+: { serviceDeskEmail+: { publicKeyFiles+: { keys: if std.isArray(v=keys) then keys else [keys] } } } } },
          // **Note:** This function appends passed data to existing values
          withKeysMixin(keys): { global+: { appConfig+: { serviceDeskEmail+: { publicKeyFiles+: { keys+: if std.isArray(v=keys) then keys else [keys] } } } } },
          // Default: `""`
          withSecret(secret): { global+: { appConfig+: { serviceDeskEmail+: { publicKeyFiles+: { secret: secret } } } } },
        },
        // Default: `""`
        withAddress(address): { global+: { appConfig+: { serviceDeskEmail+: { address: address } } } },
        withAuthToken(authToken): { global+: { appConfig+: { serviceDeskEmail+: { authToken: authToken } } } },
        // **Note:** This function merges passed data with existing values
        withAuthTokenMixin(authToken): { global+: { appConfig+: { serviceDeskEmail+: { authToken+: authToken } } } },
        withClientSecret(clientSecret): { global+: { appConfig+: { serviceDeskEmail+: { clientSecret: clientSecret } } } },
        // **Note:** This function merges passed data with existing values
        withClientSecretMixin(clientSecret): { global+: { appConfig+: { serviceDeskEmail+: { clientSecret+: clientSecret } } } },
        // Default: `true`
        withDeleteAfterDelivery(deleteAfterDelivery): { global+: { appConfig+: { serviceDeskEmail+: { deleteAfterDelivery: deleteAfterDelivery } } } },
        // Default: `"webhook"`
        withDeliveryMethod(deliveryMethod): { global+: { appConfig+: { serviceDeskEmail+: { deliveryMethod: deliveryMethod } } } },
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { serviceDeskEmail+: { enabled: enabled } } } },
        // Default: `false`
        withExpungeDeleted(expungeDeleted): { global+: { appConfig+: { serviceDeskEmail+: { expungeDeleted: expungeDeleted } } } },
        // Default: `"imap.gmail.com"`
        withHost(host): { global+: { appConfig+: { serviceDeskEmail+: { host: host } } } },
        // Default: `60`
        withIdleTimeout(idleTimeout): { global+: { appConfig+: { serviceDeskEmail+: { idleTimeout: idleTimeout } } } },
        // Default: `"imap"`
        withInboxMethod(inboxMethod): { global+: { appConfig+: { serviceDeskEmail+: { inboxMethod: inboxMethod } } } },
        withLogger(logger): { global+: { appConfig+: { serviceDeskEmail+: { logger: logger } } } },
        // **Note:** This function merges passed data with existing values
        withLoggerMixin(logger): { global+: { appConfig+: { serviceDeskEmail+: { logger+: logger } } } },
        // Default: `"inbox"`
        withMailbox(mailbox): { global+: { appConfig+: { serviceDeskEmail+: { mailbox: mailbox } } } },
        withPassword(password): { global+: { appConfig+: { serviceDeskEmail+: { password: password } } } },
        // **Note:** This function merges passed data with existing values
        withPasswordMixin(password): { global+: { appConfig+: { serviceDeskEmail+: { password+: password } } } },
        // Default: `60`
        withPollInterval(pollInterval): { global+: { appConfig+: { serviceDeskEmail+: { pollInterval: pollInterval } } } },
        // Default: `993`
        withPort(port): { global+: { appConfig+: { serviceDeskEmail+: { port: port } } } },
        withPublicKeyFiles(publicKeyFiles): { global+: { appConfig+: { serviceDeskEmail+: { publicKeyFiles: publicKeyFiles } } } },
        // **Note:** This function merges passed data with existing values
        withPublicKeyFilesMixin(publicKeyFiles): { global+: { appConfig+: { serviceDeskEmail+: { publicKeyFiles+: publicKeyFiles } } } },
        // Default: `true`
        withSsl(ssl): { global+: { appConfig+: { serviceDeskEmail+: { ssl: ssl } } } },
        // Default: `false`
        withStartTls(startTls): { global+: { appConfig+: { serviceDeskEmail+: { startTls: startTls } } } },
        // Default: `""`
        withUser(user): { global+: { appConfig+: { serviceDeskEmail+: { user: user } } } },
      },
      sidekiq: {
        // Transforms each element using the function f.
        mapRoutingRules(f): { global+: { appConfig+: { sidekiq+: { routingRules: std.map(f, super.routingRules) } } } },
        withRoutingRules(routingRules): { global+: { appConfig+: { sidekiq+: { routingRules: if std.isArray(v=routingRules) then routingRules else [routingRules] } } } },
        // **Note:** This function appends passed data to existing values
        withRoutingRulesMixin(routingRules): { global+: { appConfig+: { sidekiq+: { routingRules+: if std.isArray(v=routingRules) then routingRules else [routingRules] } } } },
      },
      smartcard: {
        withCASecret(caSecret): { global+: { appConfig+: { smartcard+: { CASecret: caSecret } } } },
        withClientCertificateRequiredHost(clientCertificateRequiredHost): { global+: { appConfig+: { smartcard+: { clientCertificateRequiredHost: clientCertificateRequiredHost } } } },
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { smartcard+: { enabled: enabled } } } },
        // Default: `false`
        withRequiredForGitAccess(requiredForGitAccess): { global+: { appConfig+: { smartcard+: { requiredForGitAccess: requiredForGitAccess } } } },
        // Default: `false`
        withSanExtensions(sanExtensions): { global+: { appConfig+: { smartcard+: { sanExtensions: sanExtensions } } } },
      },
      terraformState: {
        // Default: `"gitlab-terraform-state"`
        withBucket(bucket): { global+: { appConfig+: { terraformState+: { bucket: bucket } } } },
        withConnection(connection): { global+: { appConfig+: { terraformState+: { connection: connection } } } },
        // **Note:** This function merges passed data with existing values
        withConnectionMixin(connection): { global+: { appConfig+: { terraformState+: { connection+: connection } } } },
        // Default: `false`
        withEnabled(enabled): { global+: { appConfig+: { terraformState+: { enabled: enabled } } } },
      },
      uploads: {
        // Default: `"gitlab-uploads"`
        withBucket(bucket): { global+: { appConfig+: { uploads+: { bucket: bucket } } } },
        withConnection(connection): { global+: { appConfig+: { uploads+: { connection: connection } } } },
        // **Note:** This function merges passed data with existing values
        withConnectionMixin(connection): { global+: { appConfig+: { uploads+: { connection+: connection } } } },
        // Default: `true`
        withEnabled(enabled): { global+: { appConfig+: { uploads+: { enabled: enabled } } } },
        // Default: `true`
        withProxyDownload(proxyDownload): { global+: { appConfig+: { uploads+: { proxy_download: proxyDownload } } } },
      },
      // ActionCable allowed request origins Customize if you browse your GitLab application through multiple URLs If you have GitLab Geo enabled, then add the external URLs of every site:
      withActionCableAllowedOrigins(actionCableAllowedOrigins): { global+: { appConfig+: { actionCableAllowedOrigins: if std.isArray(v=actionCableAllowedOrigins) then actionCableAllowedOrigins else [actionCableAllowedOrigins] } } },
      // ActionCable allowed request origins Customize if you browse your GitLab application through multiple URLs If you have GitLab Geo enabled, then add the external URLs of every site:
      //
      // **Note:** This function appends passed data to existing values
      withActionCableAllowedOriginsMixin(actionCableAllowedOrigins): { global+: { appConfig+: { actionCableAllowedOrigins+: if std.isArray(v=actionCableAllowedOrigins) then actionCableAllowedOrigins else [actionCableAllowedOrigins] } } },
      withAgentPlanContent(agentPlanContent): { global+: { appConfig+: { agentPlanContent: agentPlanContent } } },
      // **Note:** This function merges passed data with existing values
      withAgentPlanContentMixin(agentPlanContent): { global+: { appConfig+: { agentPlanContent+: agentPlanContent } } },
      // https://docs.gitlab.com/charts/charts/globals#outgoing-email Amazon SES Mailer settings
      withAmazonSesMailer(amazonSesMailer): { global+: { appConfig+: { amazon_ses_mailer: amazonSesMailer } } },
      // https://docs.gitlab.com/charts/charts/globals#outgoing-email Amazon SES Mailer settings
      //
      // **Note:** This function merges passed data with existing values
      withAmazonSesMailerMixin(amazonSesMailer): { global+: { appConfig+: { amazon_ses_mailer+: amazonSesMailer } } },
      // Default: `60`
      withApplicationSettingsCacheSeconds(applicationSettingsCacheSeconds): { global+: { appConfig+: { applicationSettingsCacheSeconds: applicationSettingsCacheSeconds } } },
      // Artifact Registry configuration Connection from GitLab Rails to the Artifact Registry service. The service token is shared with that service and is operator-supplied; the chart does not generate it. Optional for self-managed; GitLab.com enables it via its own deployment values.
      withArtifactRegistry(artifactRegistry): { global+: { appConfig+: { artifactRegistry: artifactRegistry } } },
      // Artifact Registry configuration Connection from GitLab Rails to the Artifact Registry service. The service token is shared with that service and is operator-supplied; the chart does not generate it. Optional for self-managed; GitLab.com enables it via its own deployment values.
      //
      // **Note:** This function merges passed data with existing values
      withArtifactRegistryMixin(artifactRegistry): { global+: { appConfig+: { artifactRegistry+: artifactRegistry } } },
      withArtifacts(artifacts): { global+: { appConfig+: { artifacts: artifacts } } },
      // **Note:** This function merges passed data with existing values
      withArtifactsMixin(artifacts): { global+: { appConfig+: { artifacts+: artifacts } } },
      withBackups(backups): { global+: { appConfig+: { backups: backups } } },
      // **Note:** This function merges passed data with existing values
      withBackupsMixin(backups): { global+: { appConfig+: { backups+: backups } } },
      // Configure GitLab Cells. Cells is a GitLab internal-use experiment. https://docs.gitlab.com/administration/cells/
      withCell(cell): { global+: { appConfig+: { cell: cell } } },
      // Configure GitLab Cells. Cells is a GitLab internal-use experiment. https://docs.gitlab.com/administration/cells/
      //
      // **Note:** This function merges passed data with existing values
      withCellMixin(cell): { global+: { appConfig+: { cell+: cell } } },
      withCiCatalogBundles(ciCatalogBundles): { global+: { appConfig+: { ciCatalogBundles: ciCatalogBundles } } },
      // **Note:** This function merges passed data with existing values
      withCiCatalogBundlesMixin(ciCatalogBundles): { global+: { appConfig+: { ciCatalogBundles+: ciCatalogBundles } } },
      withCiIdTokens(ciIdTokens): { global+: { appConfig+: { ciIdTokens: ciIdTokens } } },
      // **Note:** This function merges passed data with existing values
      withCiIdTokensMixin(ciIdTokens): { global+: { appConfig+: { ciIdTokens+: ciIdTokens } } },
      withCiSecureFiles(ciSecureFiles): { global+: { appConfig+: { ciSecureFiles: ciSecureFiles } } },
      // **Note:** This function merges passed data with existing values
      withCiSecureFilesMixin(ciSecureFiles): { global+: { appConfig+: { ciSecureFiles+: ciSecureFiles } } },
      // https://docs.gitlab.com/charts/charts/globals#content-security-policy
      withContentSecurityPolicy(contentSecurityPolicy): { global+: { appConfig+: { contentSecurityPolicy: contentSecurityPolicy } } },
      // https://docs.gitlab.com/charts/charts/globals#content-security-policy
      //
      // **Note:** This function merges passed data with existing values
      withContentSecurityPolicyMixin(contentSecurityPolicy): { global+: { appConfig+: { contentSecurityPolicy+: contentSecurityPolicy } } },
      // https://docs.gitlab.com/charts/charts/globals#cron-jobs-related-settings
      withCronJobs(cronJobs): { global+: { appConfig+: { cron_jobs: cronJobs } } },
      // https://docs.gitlab.com/charts/charts/globals#cron-jobs-related-settings
      //
      // **Note:** This function merges passed data with existing values
      withCronJobsMixin(cronJobs): { global+: { appConfig+: { cron_jobs+: cronJobs } } },
      withDefaultColorMode(defaultColorMode): { global+: { appConfig+: { defaultColorMode: defaultColorMode } } },
      withDefaultProjectsFeatures(defaultProjectsFeatures): { global+: { appConfig+: { defaultProjectsFeatures: defaultProjectsFeatures } } },
      // **Note:** This function merges passed data with existing values
      withDefaultProjectsFeaturesMixin(defaultProjectsFeatures): { global+: { appConfig+: { defaultProjectsFeatures+: defaultProjectsFeatures } } },
      withDefaultSyntaxHighlightingTheme(defaultSyntaxHighlightingTheme): { global+: { appConfig+: { defaultSyntaxHighlightingTheme: defaultSyntaxHighlightingTheme } } },
      withDefaultTheme(defaultTheme): { global+: { appConfig+: { defaultTheme: defaultTheme } } },
      withDependencyProxy(dependencyProxy): { global+: { appConfig+: { dependencyProxy: dependencyProxy } } },
      // **Note:** This function merges passed data with existing values
      withDependencyProxyMixin(dependencyProxy): { global+: { appConfig+: { dependencyProxy+: dependencyProxy } } },
      withDuoAuth(duoAuth): { global+: { appConfig+: { duoAuth: duoAuth } } },
      // **Note:** This function merges passed data with existing values
      withDuoAuthMixin(duoAuth): { global+: { appConfig+: { duoAuth+: duoAuth } } },
      withDuoSessionCapsules(duoSessionCapsules): { global+: { appConfig+: { duoSessionCapsules: duoSessionCapsules } } },
      // **Note:** This function merges passed data with existing values
      withDuoSessionCapsulesMixin(duoSessionCapsules): { global+: { appConfig+: { duoSessionCapsules+: duoSessionCapsules } } },
      withEnableImpersonation(enableImpersonation): { global+: { appConfig+: { enableImpersonation: enableImpersonation } } },
      // Default: `true`
      withEnableSeatLink(enableSeatLink): { global+: { appConfig+: { enableSeatLink: enableSeatLink } } },
      // Default: `true`
      withEnableUsagePing(enableUsagePing): { global+: { appConfig+: { enableUsagePing: enableUsagePing } } },
      withExternalDiffs(externalDiffs): { global+: { appConfig+: { externalDiffs: externalDiffs } } },
      // **Note:** This function merges passed data with existing values
      withExternalDiffsMixin(externalDiffs): { global+: { appConfig+: { externalDiffs+: externalDiffs } } },
      // https://docs.gitlab.com/charts/charts/globals#hooking-analytics-services-to-the-gitlab-instance
      withExtra(extra): { global+: { appConfig+: { extra: extra } } },
      // https://docs.gitlab.com/charts/charts/globals#hooking-analytics-services-to-the-gitlab-instance
      //
      // **Note:** This function merges passed data with existing values
      withExtraMixin(extra): { global+: { appConfig+: { extra+: extra } } },
      withGitlabDocs(gitlabDocs): { global+: { appConfig+: { gitlab_docs: gitlabDocs } } },
      // **Note:** This function merges passed data with existing values
      withGitlabDocsMixin(gitlabDocs): { global+: { appConfig+: { gitlab_docs+: gitlabDocs } } },
      // https://docs.gitlab.com/charts/charts/globals#kas-settings
      withGitlabKas(gitlabKas): { global+: { appConfig+: { gitlab_kas: gitlabKas } } },
      // https://docs.gitlab.com/charts/charts/globals#kas-settings
      //
      // **Note:** This function merges passed data with existing values
      withGitlabKasMixin(gitlabKas): { global+: { appConfig+: { gitlab_kas+: gitlabKas } } },
      // Git import/fetch timeout
      withGraphQlTimeout(graphQlTimeout): { global+: { appConfig+: { graphQlTimeout: graphQlTimeout } } },
      // https://docs.gitlab.com/charts/charts/globals#gravatarlibravatar-settings
      withGravatar(gravatar): { global+: { appConfig+: { gravatar: gravatar } } },
      // https://docs.gitlab.com/charts/charts/globals#gravatarlibravatar-settings
      //
      // **Note:** This function merges passed data with existing values
      withGravatarMixin(gravatar): { global+: { appConfig+: { gravatar+: gravatar } } },
      // IAM-Auth service configuration Shared secret for authenticating calls from GitLab Rails to the iam-auth service
      withIamAuthService(iamAuthService): { global+: { appConfig+: { iamAuthService: iamAuthService } } },
      // IAM-Auth service configuration Shared secret for authenticating calls from GitLab Rails to the iam-auth service
      //
      // **Note:** This function merges passed data with existing values
      withIamAuthServiceMixin(iamAuthService): { global+: { appConfig+: { iamAuthService+: iamAuthService } } },
      // IAM Data Access service configuration Shared secret for authenticating calls from GitLab Rails to the iam-data-access service. Optional for self-managed; GitLab.com enables it via its own deployment values.
      withIamDataAccessService(iamDataAccessService): { global+: { appConfig+: { iamDataAccessService: iamDataAccessService } } },
      // IAM Data Access service configuration Shared secret for authenticating calls from GitLab Rails to the iam-data-access service. Optional for self-managed; GitLab.com enables it via its own deployment values.
      //
      // **Note:** This function merges passed data with existing values
      withIamDataAccessServiceMixin(iamDataAccessService): { global+: { appConfig+: { iamDataAccessService+: iamDataAccessService } } },
      // https://docs.gitlab.com/administration/settings/embedded-content/#add-or-replace-embed-providers
      withIframeProviders(iframeProviders): { global+: { appConfig+: { iframeProviders: iframeProviders } } },
      // https://docs.gitlab.com/administration/settings/embedded-content/#add-or-replace-embed-providers
      //
      // **Note:** This function merges passed data with existing values
      withIframeProvidersMixin(iframeProviders): { global+: { appConfig+: { iframeProviders+: iframeProviders } } },
      // https://docs.gitlab.com/charts/installation/command-line-options/#incoming-email-configuration https://docs.gitlab.com/charts/charts/gitlab/mailroom/#incoming-email
      withIncomingEmail(incomingEmail): { global+: { appConfig+: { incomingEmail: incomingEmail } } },
      // https://docs.gitlab.com/charts/installation/command-line-options/#incoming-email-configuration https://docs.gitlab.com/charts/charts/gitlab/mailroom/#incoming-email
      //
      // **Note:** This function merges passed data with existing values
      withIncomingEmailMixin(incomingEmail): { global+: { appConfig+: { incomingEmail+: incomingEmail } } },
      // Config that only applies to the defaults on initial install
      withInitialDefaults(initialDefaults): { global+: { appConfig+: { initialDefaults: initialDefaults } } },
      // Config that only applies to the defaults on initial install
      //
      // **Note:** This function merges passed data with existing values
      withInitialDefaultsMixin(initialDefaults): { global+: { appConfig+: { initialDefaults+: initialDefaults } } },
      withIssueClosingPattern(issueClosingPattern): { global+: { appConfig+: { issueClosingPattern: issueClosingPattern } } },
      // https://docs.gitlab.com/charts/charts/globals#kerberos
      withKerberos(kerberos): { global+: { appConfig+: { kerberos: kerberos } } },
      // https://docs.gitlab.com/charts/charts/globals#kerberos
      //
      // **Note:** This function merges passed data with existing values
      withKerberosMixin(kerberos): { global+: { appConfig+: { kerberos+: kerberos } } },
      // Deprecated. Use `orbit` instead. Support is planned for removal in GitLab 19.5.
      withKnowledgeGraph(knowledgeGraph): { global+: { appConfig+: { knowledgeGraph: knowledgeGraph } } },
      // https://docs.gitlab.com/charts/charts/globals#ldap
      withLdap(ldap): { global+: { appConfig+: { ldap: ldap } } },
      // https://docs.gitlab.com/charts/charts/globals#ldap
      //
      // **Note:** This function merges passed data with existing values
      withLdapMixin(ldap): { global+: { appConfig+: { ldap+: ldap } } },
      withLfs(lfs): { global+: { appConfig+: { lfs: lfs } } },
      // **Note:** This function merges passed data with existing values
      withLfsMixin(lfs): { global+: { appConfig+: { lfs+: lfs } } },
      withMaxRequestDurationSeconds(maxRequestDurationSeconds): { global+: { appConfig+: { maxRequestDurationSeconds: maxRequestDurationSeconds } } },
      // https://docs.gitlab.com/charts/charts/globals#outgoing-email Microsoft Graph Mailer settings
      withMicrosoftGraphMailer(microsoftGraphMailer): { global+: { appConfig+: { microsoft_graph_mailer: microsoftGraphMailer } } },
      // https://docs.gitlab.com/charts/charts/globals#outgoing-email Microsoft Graph Mailer settings
      //
      // **Note:** This function merges passed data with existing values
      withMicrosoftGraphMailerMixin(microsoftGraphMailer): { global+: { appConfig+: { microsoft_graph_mailer+: microsoftGraphMailer } } },
      // https://docs.gitlab.com/charts/charts/globals#mobile-push-notification-settings
      withMobilePush(mobilePush): { global+: { appConfig+: { mobilePush: mobilePush } } },
      // https://docs.gitlab.com/charts/charts/globals#mobile-push-notification-settings
      //
      // **Note:** This function merges passed data with existing values
      withMobilePushMixin(mobilePush): { global+: { appConfig+: { mobilePush+: mobilePush } } },
      // NATS (JetStream messaging, used for audit event streaming). An empty (or absent) `servers` list means NATS is not configured; audit event streaming then falls back to the Sidekiq delivery path.
      withNats(nats): { global+: { appConfig+: { nats: nats } } },
      // NATS (JetStream messaging, used for audit event streaming). An empty (or absent) `servers` list means NATS is not configured; audit event streaming then falls back to the Sidekiq delivery path.
      //
      // **Note:** This function merges passed data with existing values
      withNatsMixin(nats): { global+: { appConfig+: { nats+: nats } } },
      // https://docs.gitlab.com/charts/charts/globals#lfs-artifacts-uploads-packages-external-mr-diffs-and-dependency-proxy
      withObjectStore(objectStore): { global+: { appConfig+: { object_store: objectStore } } },
      // https://docs.gitlab.com/charts/charts/globals#lfs-artifacts-uploads-packages-external-mr-diffs-and-dependency-proxy
      //
      // **Note:** This function merges passed data with existing values
      withObjectStoreMixin(objectStore): { global+: { appConfig+: { object_store+: objectStore } } },
      withOidcProvider(oidcProvider): { global+: { appConfig+: { oidcProvider: oidcProvider } } },
      // **Note:** This function merges passed data with existing values
      withOidcProviderMixin(oidcProvider): { global+: { appConfig+: { oidcProvider+: oidcProvider } } },
      // https://docs.gitlab.com/charts/charts/globals#omniauth
      withOmniauth(omniauth): { global+: { appConfig+: { omniauth: omniauth } } },
      // https://docs.gitlab.com/charts/charts/globals#omniauth
      //
      // **Note:** This function merges passed data with existing values
      withOmniauthMixin(omniauth): { global+: { appConfig+: { omniauth+: omniauth } } },
      withOrbit(orbit): { global+: { appConfig+: { orbit: orbit } } },
      // Org Mover internal API (GitLab Cells). Consumed by webservice only. https://docs.gitlab.com/charts/development/cells/org_mover/
      withOrgMover(orgMover): { global+: { appConfig+: { orgMover: orgMover } } },
      // Org Mover internal API (GitLab Cells). Consumed by webservice only. https://docs.gitlab.com/charts/development/cells/org_mover/
      //
      // **Note:** This function merges passed data with existing values
      withOrgMoverMixin(orgMover): { global+: { appConfig+: { orgMover+: orgMover } } },
      withPackages(packages): { global+: { appConfig+: { packages: packages } } },
      // **Note:** This function merges passed data with existing values
      withPackagesMixin(packages): { global+: { appConfig+: { packages+: packages } } },
      // https://docs.gitlab.com/charts/charts/globals#general-application-settings
      //
      // Default: `""`
      withRelativeUrlRoot(relativeUrlRoot): { global+: { appConfig+: { relativeUrlRoot: relativeUrlRoot } } },
      // https://docs.gitlab.com/charts/charts/globals#configure-appconfig-settings
      withSentry(sentry): { global+: { appConfig+: { sentry: sentry } } },
      // https://docs.gitlab.com/charts/charts/globals#configure-appconfig-settings
      //
      // **Note:** This function merges passed data with existing values
      withSentryMixin(sentry): { global+: { appConfig+: { sentry+: sentry } } },
      // https://docs.gitlab.com/charts/charts/gitlab/mailroom/#service-desk-email
      withServiceDeskEmail(serviceDeskEmail): { global+: { appConfig+: { serviceDeskEmail: serviceDeskEmail } } },
      // https://docs.gitlab.com/charts/charts/gitlab/mailroom/#service-desk-email
      //
      // **Note:** This function merges passed data with existing values
      withServiceDeskEmailMixin(serviceDeskEmail): { global+: { appConfig+: { serviceDeskEmail+: serviceDeskEmail } } },
      // https://docs.gitlab.com/charts/charts/globals#service-ping-settings
      withServicePing(servicePing): { global+: { appConfig+: { servicePing: servicePing } } },
      withSidekiq(sidekiq): { global+: { appConfig+: { sidekiq: sidekiq } } },
      // **Note:** This function merges passed data with existing values
      withSidekiqMixin(sidekiq): { global+: { appConfig+: { sidekiq+: sidekiq } } },
      withSmartcard(smartcard): { global+: { appConfig+: { smartcard: smartcard } } },
      // **Note:** This function merges passed data with existing values
      withSmartcardMixin(smartcard): { global+: { appConfig+: { smartcard+: smartcard } } },
      withTerraformState(terraformState): { global+: { appConfig+: { terraformState: terraformState } } },
      // **Note:** This function merges passed data with existing values
      withTerraformStateMixin(terraformState): { global+: { appConfig+: { terraformState+: terraformState } } },
      withUploads(uploads): { global+: { appConfig+: { uploads: uploads } } },
      // **Note:** This function merges passed data with existing values
      withUploadsMixin(uploads): { global+: { appConfig+: { uploads+: uploads } } },
      // Default: `true`
      withUsernameChangingEnabled(usernameChangingEnabled): { global+: { appConfig+: { usernameChangingEnabled: usernameChangingEnabled } } },
      withWebhookTimeout(webhookTimeout): { global+: { appConfig+: { webhookTimeout: webhookTimeout } } },
      withWorkspaces(workspaces): { global+: { appConfig+: { workspaces: workspaces } } },
      // **Note:** This function merges passed data with existing values
      withWorkspacesMixin(workspaces): { global+: { appConfig+: { workspaces+: workspaces } } },
    },
    // https://docs.gitlab.com/charts/charts/globals#application-resource
    application: {
      // Transforms each element using the function f.
      mapLinks(f): { global+: { application+: { links: std.map(f, super.links) } } },
      // Default: `true`
      withAllowClusterRoles(allowClusterRoles): { global+: { application+: { allowClusterRoles: allowClusterRoles } } },
      // Default: `false`
      withCreate(create): { global+: { application+: { create: create } } },
      withLinks(links): { global+: { application+: { links: if std.isArray(v=links) then links else [links] } } },
      // **Note:** This function appends passed data to existing values
      withLinksMixin(links): { global+: { application+: { links+: if std.isArray(v=links) then links else [links] } } },
    },
    // Override the API version to use for CronJob
    batch: {
      cronJob: {
        // Default: `""`
        withApiVersion(apiVersion): { global+: { batch+: { cronJob+: { apiVersion: apiVersion } } } },
      },
      withCronJob(cronJob): { global+: { batch+: { cronJob: cronJob } } },
      // **Note:** This function merges passed data with existing values
      withCronJobMixin(cronJob): { global+: { batch+: { cronJob+: cronJob } } },
    },
    // https://docs.gitlab.com/charts/charts/globals#custom-certificate-authorities configuration of certificates container & custom CA injection
    certificates: {
      image: {
        // Default: `"registry.gitlab.com/gitlab-org/build/cng/certificates"`
        withRepository(repository): { global+: { certificates+: { image+: { repository: repository } } } },
      },
      // Transforms each element using the function f.
      mapCustomCAs(f): { global+: { certificates+: { customCAs: std.map(f, super.customCAs) } } },
      withCustomCAs(customCAs): { global+: { certificates+: { customCAs: if std.isArray(v=customCAs) then customCAs else [customCAs] } } },
      // **Note:** This function appends passed data to existing values
      withCustomCAsMixin(customCAs): { global+: { certificates+: { customCAs+: if std.isArray(v=customCAs) then customCAs else [customCAs] } } },
      withImage(image): { global+: { certificates+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { global+: { certificates+: { image+: image } } },
    },
    common: {
      withLabels(labels): { global+: { common+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { global+: { common+: { labels+: labels } } },
    },
    // Global Deployment Annotations
    deployment: {
      withAnnotations(annotations): { global+: { deployment+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { global+: { deployment+: { annotations+: annotations } } },
    },
    // https://docs.gitlab.com/charts/charts/globals#outgoing-email Email persona used in email sent by GitLab
    email: {
      smime: {
        // Default: `"tls.crt"`
        withCertName(certName): { global+: { email+: { smime+: { certName: certName } } } },
        // Default: `false`
        withEnabled(enabled): { global+: { email+: { smime+: { enabled: enabled } } } },
        // Default: `"tls.key"`
        withKeyName(keyName): { global+: { email+: { smime+: { keyName: keyName } } } },
        // Default: `""`
        withSecretName(secretName): { global+: { email+: { smime+: { secretName: secretName } } } },
      },
      // Default: `"GitLab"`
      withDisplayName(displayName): { global+: { email+: { display_name: displayName } } },
      // Default: `true`
      withEnabled(enabled): { global+: { email+: { enabled: enabled } } },
      // Default: `""`
      withFrom(from): { global+: { email+: { from: from } } },
      // Default: `""`
      withReplyTo(replyTo): { global+: { email+: { reply_to: replyTo } } },
      withSmime(smime): { global+: { email+: { smime: smime } } },
      // **Note:** This function merges passed data with existing values
      withSmimeMixin(smime): { global+: { email+: { smime+: smime } } },
      // Default: `""`
      withSubjectSuffix(subjectSuffix): { global+: { email+: { subject_suffix: subjectSuffix } } },
    },
    gatewayApi: {
      // Default: `true`
      withConfigureCertmanager(configureCertmanager): { global+: { gatewayApi+: { configureCertmanager: configureCertmanager } } },
      // Configure Envoy Gateway's Gateway API resources (GatewayClass, EnvoyProxy, ClientTrafficPolicy, BackendTrafficPolicy, SecurityPolicy) without installing the bundled Envoy Gateway subchart. Defaults to the value of installEnvoy, unless set explicitly.
      withConfigureEnvoy(configureEnvoy): { global+: { gatewayApi+: { configureEnvoy: configureEnvoy } } },
      // Default: `true`
      withEnabled(enabled): { global+: { gatewayApi+: { enabled: enabled } } },
      // Set when a load balancer in front of the Gateway terminates TLS. The managed Gateway then serves HTTP on gatewayApiResources.gateway.port (default 443), and the chart-managed HTTPRoutes set `X-Forwarded-Proto: https`. Requires global.hosts.https. https://docs.gitlab.com/charts/advanced/gateway-api/#tls-terminated-at-a-load-balancer
      //
      // Default: `false`
      withExternalTlsTermination(externalTlsTermination): { global+: { gatewayApi+: { externalTlsTermination: externalTlsTermination } } },
      withGatewayRef(gatewayRef): { global+: { gatewayApi+: { gatewayRef: gatewayRef } } },
      // **Note:** This function merges passed data with existing values
      withGatewayRefMixin(gatewayRef): { global+: { gatewayApi+: { gatewayRef+: gatewayRef } } },
      // Default: `true`
      withHttpToHttpsRedirect(httpToHttpsRedirect): { global+: { gatewayApi+: { httpToHttpsRedirect: httpToHttpsRedirect } } },
      // Default: `true`
      withInstallEnvoy(installEnvoy): { global+: { gatewayApi+: { installEnvoy: installEnvoy } } },
    },
    // https://docs.gitlab.com/charts/advanced/geo/
    geo: {
      gatewayApi: {
        // Additional hostname for GitLab Geo. Should be set to the "Internal URL" (URL for inter-site communication) on primary Geo sites, and to the external/unified URL on secondary Geo sites.
        //
        // Default: `""`
        withAdditionalHostname(additionalHostname): { global+: { geo+: { gatewayApi+: { additionalHostname: additionalHostname } } } },
      },
      // PostgreSQL connection details only needed for `secondary`
      psql: {
        withPassword(password): { global+: { geo+: { psql+: { password: password } } } },
        // **Note:** This function merges passed data with existing values
        withPasswordMixin(password): { global+: { geo+: { psql+: { password+: password } } } },
      },
      registry: {
        replication: {
          // Default: `false`
          withEnabled(enabled): { global+: { geo+: { registry+: { replication+: { enabled: enabled } } } } },
          withPrimaryApiUrl(primaryApiUrl): { global+: { geo+: { registry+: { replication+: { primaryApiUrl: primaryApiUrl } } } } },
        },
        withReplication(replication): { global+: { geo+: { registry+: { replication: replication } } } },
        // **Note:** This function merges passed data with existing values
        withReplicationMixin(replication): { global+: { geo+: { registry+: { replication+: replication } } } },
      },
      // Default: `false`
      withEnabled(enabled): { global+: { geo+: { enabled: enabled } } },
      withGatewayApi(gatewayApi): { global+: { geo+: { gatewayApi: gatewayApi } } },
      // **Note:** This function merges passed data with existing values
      withGatewayApiMixin(gatewayApi): { global+: { geo+: { gatewayApi+: gatewayApi } } },
      // Geo Secondary only nodeName allows multiple instances behind a load balancer.
      withNodeName(nodeName): { global+: { geo+: { nodeName: nodeName } } },
      // PostgreSQL connection details only needed for `secondary`
      withPsql(psql): { global+: { geo+: { psql: psql } } },
      // PostgreSQL connection details only needed for `secondary`
      //
      // **Note:** This function merges passed data with existing values
      withPsqlMixin(psql): { global+: { geo+: { psql+: psql } } },
      withRegistry(registry): { global+: { geo+: { registry: registry } } },
      // **Note:** This function merges passed data with existing values
      withRegistryMixin(registry): { global+: { geo+: { registry+: registry } } },
      // Valid values: primary, secondary
      //
      // Default: `"primary"`
      withRole(role): { global+: { geo+: { role: role } } },
    },
    // https://docs.gitlab.com/charts/charts/globals#configure-gitaly-settings
    gitaly: {
      client: {
        // Default: `4`
        withMaxAttempts(maxAttempts): { global+: { gitaly+: { client+: { maxAttempts: maxAttempts } } } },
        // Default: `"1.4s"`
        withMaxBackoff(maxBackoff): { global+: { gitaly+: { client+: { maxBackoff: maxBackoff } } } },
      },
      internal: {
        // Transforms each element using the function f.
        mapNames(f): { global+: { gitaly+: { internal+: { names: std.map(f, super.names) } } } },
        withNames(names): { global+: { gitaly+: { internal+: { names: if std.isArray(v=names) then names else [names] } } } },
        // **Note:** This function appends passed data to existing values
        withNamesMixin(names): { global+: { gitaly+: { internal+: { names+: if std.isArray(v=names) then names else [names] } } } },
      },
      // Transforms each element using the function f.
      mapExternal(f): { global+: { gitaly+: { external: std.map(f, super.external) } } },
      service: {
        tls: {
          // Default: `8076`
          withExternalPort(externalPort): { global+: { gitaly+: { service+: { tls+: { externalPort: externalPort } } } } },
          // Default: `8076`
          withInternalPort(internalPort): { global+: { gitaly+: { service+: { tls+: { internalPort: internalPort } } } } },
        },
        // Default: `8075`
        withExternalPort(externalPort): { global+: { gitaly+: { service+: { externalPort: externalPort } } } },
        // Default: `8075`
        withInternalPort(internalPort): { global+: { gitaly+: { service+: { internalPort: internalPort } } } },
        // Default: `"gitaly"`
        withName(name): { global+: { gitaly+: { service+: { name: name } } } },
        withTls(tls): { global+: { gitaly+: { service+: { tls: tls } } } },
        // **Note:** This function merges passed data with existing values
        withTlsMixin(tls): { global+: { gitaly+: { service+: { tls+: tls } } } },
        // Default: `"ClusterIP"`
        withType(type): { global+: { gitaly+: { service+: { type: type } } } },
      },
      tls: {
        // Default: `false`
        withEnabled(enabled): { global+: { gitaly+: { tls+: { enabled: enabled } } } },
      },
      withAuthToken(authToken): { global+: { gitaly+: { authToken: authToken } } },
      // **Note:** This function merges passed data with existing values
      withAuthTokenMixin(authToken): { global+: { gitaly+: { authToken+: authToken } } },
      withClient(client): { global+: { gitaly+: { client: client } } },
      // **Note:** This function merges passed data with existing values
      withClientMixin(client): { global+: { gitaly+: { client+: client } } },
      // Default: `true`
      withEnabled(enabled): { global+: { gitaly+: { enabled: enabled } } },
      withExternal(external): { global+: { gitaly+: { external: if std.isArray(v=external) then external else [external] } } },
      // **Note:** This function appends passed data to existing values
      withExternalMixin(external): { global+: { gitaly+: { external+: if std.isArray(v=external) then external else [external] } } },
      withInternal(internal): { global+: { gitaly+: { internal: internal } } },
      // **Note:** This function merges passed data with existing values
      withInternalMixin(internal): { global+: { gitaly+: { internal+: internal } } },
      withService(service): { global+: { gitaly+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { global+: { gitaly+: { service+: service } } },
      withTls(tls): { global+: { gitaly+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { global+: { gitaly+: { tls+: tls } } },
    },
    gitlab: {
      // Enterprise license for this GitLab installation Secret created according to https://docs.gitlab.com/charts/installation/secrets#initial-enterprise-license If allowing shared-secrets generation, this is OPTIONAL.
      withLicense(license): { global+: { gitlab+: { license: license } } },
      // Enterprise license for this GitLab installation Secret created according to https://docs.gitlab.com/charts/installation/secrets#initial-enterprise-license If allowing shared-secrets generation, this is OPTIONAL.
      //
      // **Note:** This function merges passed data with existing values
      withLicenseMixin(license): { global+: { gitlab+: { license+: license } } },
    },
    gitlabBase: {
      image: {
        // Default: `"registry.gitlab.com/gitlab-org/build/cng/gitlab-base"`
        withRepository(repository): { global+: { gitlabBase+: { image+: { repository: repository } } } },
      },
      withImage(image): { global+: { gitlabBase+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { global+: { gitlabBase+: { image+: image } } },
    },
    // https://docs.gitlab.com/charts/charts/globals#configure-host-settings
    hosts: {
      withAiGateway(aiGateway): { global+: { hosts+: { aiGateway: aiGateway } } },
      // **Note:** This function merges passed data with existing values
      withAiGatewayMixin(aiGateway): { global+: { hosts+: { aiGateway+: aiGateway } } },
      // Default: `"example.com"`
      withDomain(domain): { global+: { hosts+: { domain: domain } } },
      withExternalIP(externalIP): { global+: { hosts+: { externalIP: externalIP } } },
      withGitlab(gitlab): { global+: { hosts+: { gitlab: gitlab } } },
      // **Note:** This function merges passed data with existing values
      withGitlabMixin(gitlab): { global+: { hosts+: { gitlab+: gitlab } } },
      withHostSuffix(hostSuffix): { global+: { hosts+: { hostSuffix: hostSuffix } } },
      // Default: `true`
      withHttps(https): { global+: { hosts+: { https: https } } },
      withKas(kas): { global+: { hosts+: { kas: kas } } },
      // **Note:** This function merges passed data with existing values
      withKasMixin(kas): { global+: { hosts+: { kas+: kas } } },
      withOpenbao(openbao): { global+: { hosts+: { openbao: openbao } } },
      // **Note:** This function merges passed data with existing values
      withOpenbaoMixin(openbao): { global+: { hosts+: { openbao+: openbao } } },
      withPages(pages): { global+: { hosts+: { pages: pages } } },
      // **Note:** This function merges passed data with existing values
      withPagesMixin(pages): { global+: { hosts+: { pages+: pages } } },
      withRegistry(registry): { global+: { hosts+: { registry: registry } } },
      // **Note:** This function merges passed data with existing values
      withRegistryMixin(registry): { global+: { hosts+: { registry+: registry } } },
      withSmartcard(smartcard): { global+: { hosts+: { smartcard: smartcard } } },
      // **Note:** This function merges passed data with existing values
      withSmartcardMixin(smartcard): { global+: { hosts+: { smartcard+: smartcard } } },
      withSsh(ssh): { global+: { hosts+: { ssh: ssh } } },
      withTls(tls): { global+: { hosts+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { global+: { hosts+: { tls+: tls } } },
      withWorkspaces(workspaces): { global+: { hosts+: { workspaces: workspaces } } },
      // **Note:** This function merges passed data with existing values
      withWorkspacesMixin(workspaces): { global+: { hosts+: { workspaces+: workspaces } } },
    },
    // Override the API version to use for HorizontalPodAutoscaler
    hpa: {
      // Default: `""`
      withApiVersion(apiVersion): { global+: { hpa+: { apiVersion: apiVersion } } },
    },
    // https://docs.gitlab.com/charts/charts/globals#configure-ingress-settings
    ingress: {
      withAnnotations(annotations): { global+: { ingress+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { global+: { ingress+: { annotations+: annotations } } },
      // Default: `""`
      withApiVersion(apiVersion): { global+: { ingress+: { apiVersion: apiVersion } } },
      // Default: `false`
      withConfigureCertmanager(configureCertmanager): { global+: { ingress+: { configureCertmanager: configureCertmanager } } },
      // Default: `false`
      withEnabled(enabled): { global+: { ingress+: { enabled: enabled } } },
      // Default: `"/"`
      withPath(path): { global+: { ingress+: { path: path } } },
      // Default: `"Prefix"`
      withPathType(pathType): { global+: { ingress+: { pathType: pathType } } },
      // Default: `"nginx"`
      withProvider(provider): { global+: { ingress+: { provider: provider } } },
      withTls(tls): { global+: { ingress+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { global+: { ingress+: { tls+: tls } } },
      // Default: `false`
      withUseNewIngressForCerts(useNewIngressForCerts): { global+: { ingress+: { useNewIngressForCerts: useNewIngressForCerts } } },
    },
    // https://docs.gitlab.com/charts/charts/globals/#jobs
    job: {
      withNameSuffixOverride(nameSuffixOverride): { global+: { job+: { nameSuffixOverride: nameSuffixOverride } } },
    },
    // https://docs.gitlab.com/charts/charts/gitlab/kas/
    kas: {
      ingress: {
        grpc: {
          // Whether the KAS gRPC Ingress is rendered, and therefore whether agents are pointed at grpcs:// when Ingress is used. Unset renders it for the NGINX Ingress provider only. Set `true` or `false` to force it. Traefik needs `true`, after its entrypoint is configured for gRPC: https://docs.gitlab.com/charts/charts/gitlab/kas/#traefik
          withEnabled(enabled): { global+: { kas+: { ingress+: { grpc+: { enabled: enabled } } } } },
        },
        withGrpc(grpc): { global+: { kas+: { ingress+: { grpc: grpc } } } },
        // **Note:** This function merges passed data with existing values
        withGrpcMixin(grpc): { global+: { kas+: { ingress+: { grpc+: grpc } } } },
      },
      service: {
        // port for connections from the GitLab backend
        //
        // Default: `8153`
        withApiExternalPort(apiExternalPort): { global+: { kas+: { service+: { apiExternalPort: apiExternalPort } } } },
      },
      tls: {
        // Default: `false`
        withEnabled(enabled): { global+: { kas+: { tls+: { enabled: enabled } } } },
        // Default: `true`
        withVerify(verify): { global+: { kas+: { tls+: { verify: verify } } } },
      },
      // Default: `true`
      withEnabled(enabled): { global+: { kas+: { enabled: enabled } } },
      withIngress(ingress): { global+: { kas+: { ingress: ingress } } },
      // **Note:** This function merges passed data with existing values
      withIngressMixin(ingress): { global+: { kas+: { ingress+: ingress } } },
      withService(service): { global+: { kas+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { global+: { kas+: { service+: service } } },
      withTls(tls): { global+: { kas+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { global+: { kas+: { tls+: tls } } },
    },
    // Enable KEDA globally (https://keda.sh/)
    keda: {
      // Default: `false`
      withEnabled(enabled): { global+: { keda+: { enabled: enabled } } },
    },
    // kubectl image used by hooks to carry out specific jobs
    kubectl: {
      image: {
        // Default: `"registry.gitlab.com/gitlab-org/build/cng/kubectl"`
        withRepository(repository): { global+: { kubectl+: { image+: { repository: repository } } } },
      },
      securityContext: {
        seccompProfile: {
          // Default: `"RuntimeDefault"`
          withType(type): { global+: { kubectl+: { securityContext+: { seccompProfile+: { type: type } } } } },
        },
        // Default: `65534`
        withFsGroup(fsGroup): { global+: { kubectl+: { securityContext+: { fsGroup: fsGroup } } } },
        // in most base images, this is `nobody:nogroup`
        //
        // Default: `65534`
        withRunAsUser(runAsUser): { global+: { kubectl+: { securityContext+: { runAsUser: runAsUser } } } },
        withSeccompProfile(seccompProfile): { global+: { kubectl+: { securityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { global+: { kubectl+: { securityContext+: { seccompProfile+: seccompProfile } } } },
      },
      withImage(image): { global+: { kubectl+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { global+: { kubectl+: { image+: image } } },
      withSecurityContext(securityContext): { global+: { kubectl+: { securityContext: securityContext } } },
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { global+: { kubectl+: { securityContext+: securityContext } } },
    },
    // Override enablement of ServiceMonitor and PodMonitor objects.
    monitoring: {
      // Default: `false`
      withEnabled(enabled): { global+: { monitoring+: { enabled: enabled } } },
    },
    oauth: {
      withGitlabPages(gitlabPages): { global+: { oauth+: { 'gitlab-pages': gitlabPages } } },
      // **Note:** This function merges passed data with existing values
      withGitlabPagesMixin(gitlabPages): { global+: { oauth+: { 'gitlab-pages'+: gitlabPages } } },
    },
    // https://docs.gitlab.com/ci/secrets/ Experimental, unsupported
    openbao: {
      httpAudit: {
        // Default: `"token"`
        withKey(key): { global+: { openbao+: { httpAudit+: { key: key } } } },
        // Default: `""`
        withSecret(secret): { global+: { openbao+: { httpAudit+: { secret: secret } } } },
      },
      psql: {
        // OpenBao database config. Accessible by toolbox for backup/restore. Configure host, database, username, password.
        //
        // Default: `"openbao"`
        withDatabase(database): { global+: { openbao+: { psql+: { database: database } } } },
        // Default: `"openbao"`
        withUsername(username): { global+: { openbao+: { psql+: { username: username } } } },
      },
      unseal: {
        // Fields of the unseal secret holding the current and previous keys. Rotation adds the new key under a new field and switches currentKeyField to it, so no key is overwritten. currentKeyField defaults to "key" because that is the field existing installs already have. https://docs.gitlab.com/charts/charts/openbao/#rotate-the-static-unseal-key
        //
        // Default: `"key"`
        withCurrentKeyField(currentKeyField): { global+: { openbao+: { unseal+: { currentKeyField: currentKeyField } } } },
        // Default: `""`
        withPreviousKeyField(previousKeyField): { global+: { openbao+: { unseal+: { previousKeyField: previousKeyField } } } },
      },
      // Default: `false`
      withEnabled(enabled): { global+: { openbao+: { enabled: enabled } } },
      withHost(host): { global+: { openbao+: { host: host } } },
      withHttpAudit(httpAudit): { global+: { openbao+: { httpAudit: httpAudit } } },
      // **Note:** This function merges passed data with existing values
      withHttpAuditMixin(httpAudit): { global+: { openbao+: { httpAudit+: httpAudit } } },
      withHttps(https): { global+: { openbao+: { https: https } } },
      withPsql(psql): { global+: { openbao+: { psql: psql } } },
      // **Note:** This function merges passed data with existing values
      withPsqlMixin(psql): { global+: { openbao+: { psql+: psql } } },
      withUnseal(unseal): { global+: { openbao+: { unseal: unseal } } },
      // **Note:** This function merges passed data with existing values
      withUnsealMixin(unseal): { global+: { openbao+: { unseal+: unseal } } },
      // If present, must be a complete URI
      withUrl(url): { global+: { openbao+: { url: url } } },
    },
    pages: {
      localStore: {
        // Default: `false`
        withEnabled(enabled): { global+: { pages+: { localStore+: { enabled: enabled } } } },
      },
      // Transforms each element using the function f.
      mapExternalHttp(f): { global+: { pages+: { externalHttp: std.map(f, super.externalHttp) } } },
      // Transforms each element using the function f.
      mapExternalHttps(f): { global+: { pages+: { externalHttps: std.map(f, super.externalHttps) } } },
      objectStore: {
        // Default: `"gitlab-pages"`
        withBucket(bucket): { global+: { pages+: { objectStore+: { bucket: bucket } } } },
        withConnection(connection): { global+: { pages+: { objectStore+: { connection: connection } } } },
        // **Note:** This function merges passed data with existing values
        withConnectionMixin(connection): { global+: { pages+: { objectStore+: { connection+: connection } } } },
        // Default: `true`
        withEnabled(enabled): { global+: { pages+: { objectStore+: { enabled: enabled } } } },
      },
      // Default: `false`
      withAccessControl(accessControl): { global+: { pages+: { accessControl: accessControl } } },
      withApiSecret(apiSecret): { global+: { pages+: { apiSecret: apiSecret } } },
      // **Note:** This function merges passed data with existing values
      withApiSecretMixin(apiSecret): { global+: { pages+: { apiSecret+: apiSecret } } },
      // Default: `true`
      withArtifactsServer(artifactsServer): { global+: { pages+: { artifactsServer: artifactsServer } } },
      withAuthSecret(authSecret): { global+: { pages+: { authSecret: authSecret } } },
      // **Note:** This function merges passed data with existing values
      withAuthSecretMixin(authSecret): { global+: { pages+: { authSecret+: authSecret } } },
      withCustomDomainMode(customDomainMode): { global+: { pages+: { customDomainMode: customDomainMode } } },
      // Default: `false`
      withEnabled(enabled): { global+: { pages+: { enabled: enabled } } },
      withExternalHttp(externalHttp): { global+: { pages+: { externalHttp: if std.isArray(v=externalHttp) then externalHttp else [externalHttp] } } },
      // **Note:** This function appends passed data to existing values
      withExternalHttpMixin(externalHttp): { global+: { pages+: { externalHttp+: if std.isArray(v=externalHttp) then externalHttp else [externalHttp] } } },
      withExternalHttps(externalHttps): { global+: { pages+: { externalHttps: if std.isArray(v=externalHttps) then externalHttps else [externalHttps] } } },
      // **Note:** This function appends passed data to existing values
      withExternalHttpsMixin(externalHttps): { global+: { pages+: { externalHttps+: if std.isArray(v=externalHttps) then externalHttps else [externalHttps] } } },
      withHost(host): { global+: { pages+: { host: host } } },
      // default true
      withHttps(https): { global+: { pages+: { https: https } } },
      withLocalStore(localStore): { global+: { pages+: { localStore: localStore } } },
      // **Note:** This function merges passed data with existing values
      withLocalStoreMixin(localStore): { global+: { pages+: { localStore+: localStore } } },
      // Default: `false`
      withNamespaceInPath(namespaceInPath): { global+: { pages+: { namespaceInPath: namespaceInPath } } },
      withObjectStore(objectStore): { global+: { pages+: { objectStore: objectStore } } },
      // **Note:** This function merges passed data with existing values
      withObjectStoreMixin(objectStore): { global+: { pages+: { objectStore+: objectStore } } },
      withPath(path): { global+: { pages+: { path: path } } },
      withPort(port): { global+: { pages+: { port: port } } },
    },
    // Override the API version to use for PodDisruptionBudget
    pdb: {
      // Default: `""`
      withApiVersion(apiVersion): { global+: { pdb+: { apiVersion: apiVersion } } },
    },
    // Supplemental Pod labels. Will not be used for selectors.
    pod: {
      withLabels(labels): { global+: { pod+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { global+: { pod+: { labels+: labels } } },
    },
    praefect: {
      // Transforms each element using the function f.
      mapVirtualStorages(f): { global+: { praefect+: { virtualStorages: std.map(f, super.virtualStorages) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapVirtualStoragesByName(name, transformFunc): { global+: { praefect+: { virtualStorages: [if c.name == name then transformFunc(c) else c for c in super.virtualStorages] } } },
      psql: {
        withSsl(ssl): { global+: { praefect+: { psql+: { ssl: ssl } } } },
        // **Note:** This function merges passed data with existing values
        withSslMixin(ssl): { global+: { praefect+: { psql+: { ssl+: ssl } } } },
        // Default: `"disable"`
        withSslMode(sslMode): { global+: { praefect+: { psql+: { sslMode: sslMode } } } },
      },
      service: {
        tls: {
          // Default: `8076`
          withExternalPort(externalPort): { global+: { praefect+: { service+: { tls+: { externalPort: externalPort } } } } },
          // Default: `8076`
          withInternalPort(internalPort): { global+: { praefect+: { service+: { tls+: { internalPort: internalPort } } } } },
        },
        // Default: `8075`
        withExternalPort(externalPort): { global+: { praefect+: { service+: { externalPort: externalPort } } } },
        // Default: `8075`
        withInternalPort(internalPort): { global+: { praefect+: { service+: { internalPort: internalPort } } } },
        // Default: `"praefect"`
        withName(name): { global+: { praefect+: { service+: { name: name } } } },
        withTls(tls): { global+: { praefect+: { service+: { tls: tls } } } },
        // **Note:** This function merges passed data with existing values
        withTlsMixin(tls): { global+: { praefect+: { service+: { tls+: tls } } } },
        // Default: `"ClusterIP"`
        withType(type): { global+: { praefect+: { service+: { type: type } } } },
      },
      tls: {
        // Default: `false`
        withEnabled(enabled): { global+: { praefect+: { tls+: { enabled: enabled } } } },
      },
      // Helpers to construct a single item of `virtualStorages`.
      virtualStorages: {
        // Default: `3`
        withGitalyReplicas(gitalyReplicas): { gitalyReplicas: gitalyReplicas },
        // Default: `1`
        withMaxUnavailable(maxUnavailable): { maxUnavailable: maxUnavailable },
        // Default: `"default"`
        withName(name): { name: name },
      },
      withAuthToken(authToken): { global+: { praefect+: { authToken: authToken } } },
      // **Note:** This function merges passed data with existing values
      withAuthTokenMixin(authToken): { global+: { praefect+: { authToken+: authToken } } },
      // Default: `true`
      withAutoMigrate(autoMigrate): { global+: { praefect+: { autoMigrate: autoMigrate } } },
      withDbSecret(dbSecret): { global+: { praefect+: { dbSecret: dbSecret } } },
      // **Note:** This function merges passed data with existing values
      withDbSecretMixin(dbSecret): { global+: { praefect+: { dbSecret+: dbSecret } } },
      // Default: `false`
      withEnabled(enabled): { global+: { praefect+: { enabled: enabled } } },
      // Default: `"pool.ntp.org"`
      withNtpHost(ntpHost): { global+: { praefect+: { ntpHost: ntpHost } } },
      withPsql(psql): { global+: { praefect+: { psql: psql } } },
      // **Note:** This function merges passed data with existing values
      withPsqlMixin(psql): { global+: { praefect+: { psql+: psql } } },
      // Default: `true`
      withReplaceInternalGitaly(replaceInternalGitaly): { global+: { praefect+: { replaceInternalGitaly: replaceInternalGitaly } } },
      withService(service): { global+: { praefect+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { global+: { praefect+: { service+: service } } },
      withTls(tls): { global+: { praefect+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { global+: { praefect+: { tls+: tls } } },
      withVirtualStorages(virtualStorages): { global+: { praefect+: { virtualStorages: if std.isArray(v=virtualStorages) then virtualStorages else [virtualStorages] } } },
      // **Note:** This function appends passed data to existing values
      withVirtualStoragesMixin(virtualStorages): { global+: { praefect+: { virtualStorages+: if std.isArray(v=virtualStorages) then virtualStorages else [virtualStorages] } } },
    },
    // https://docs.gitlab.com/charts/charts/globals#configure-postgresql-settings
    psql: {
      // Transforms each element using the function f.
      mapKnownDecompositions(f): { global+: { psql+: { knownDecompositions: std.map(f, super.knownDecompositions) } } },
      withCi(ci): { global+: { psql+: { ci: ci } } },
      // **Note:** This function merges passed data with existing values
      withCiMixin(ci): { global+: { psql+: { ci+: ci } } },
      withConnectTimeout(connectTimeout): { global+: { psql+: { connectTimeout: connectTimeout } } },
      withKeepalives(keepalives): { global+: { psql+: { keepalives: keepalives } } },
      withKeepalivesCount(keepalivesCount): { global+: { psql+: { keepalivesCount: keepalivesCount } } },
      withKeepalivesIdle(keepalivesIdle): { global+: { psql+: { keepalivesIdle: keepalivesIdle } } },
      withKeepalivesInterval(keepalivesInterval): { global+: { psql+: { keepalivesInterval: keepalivesInterval } } },
      // This exists to support template handling
      withKnownDecompositions(knownDecompositions): { global+: { psql+: { knownDecompositions: if std.isArray(v=knownDecompositions) then knownDecompositions else [knownDecompositions] } } },
      // This exists to support template handling
      //
      // **Note:** This function appends passed data to existing values
      withKnownDecompositionsMixin(knownDecompositions): { global+: { psql+: { knownDecompositions+: if std.isArray(v=knownDecompositions) then knownDecompositions else [knownDecompositions] } } },
      withMain(main): { global+: { psql+: { main: main } } },
      // **Note:** This function merges passed data with existing values
      withMainMixin(main): { global+: { psql+: { main+: main } } },
      withPassword(password): { global+: { psql+: { password: password } } },
      // **Note:** This function merges passed data with existing values
      withPasswordMixin(password): { global+: { psql+: { password+: password } } },
      withTcpUserTimeout(tcpUserTimeout): { global+: { psql+: { tcpUserTimeout: tcpUserTimeout } } },
    },
    // Rails generic setting, applicable to all Rails-based containers
    rails: {
      // Enable / disable Shopify/Bootsnap cache
      bootsnap: {
        // Default: `true`
        withEnabled(enabled): { global+: { rails+: { bootsnap+: { enabled: enabled } } } },
      },
      sessionStore: {
        // Default: `""`
        withSessionCookieTokenPrefix(sessionCookieTokenPrefix): { global+: { rails+: { sessionStore+: { sessionCookieTokenPrefix: sessionCookieTokenPrefix } } } },
      },
      // Enable / disable Shopify/Bootsnap cache
      withBootsnap(bootsnap): { global+: { rails+: { bootsnap: bootsnap } } },
      // Enable / disable Shopify/Bootsnap cache
      //
      // **Note:** This function merges passed data with existing values
      withBootsnapMixin(bootsnap): { global+: { rails+: { bootsnap+: bootsnap } } },
      withSessionStore(sessionStore): { global+: { rails+: { sessionStore: sessionStore } } },
      // **Note:** This function merges passed data with existing values
      withSessionStoreMixin(sessionStore): { global+: { rails+: { sessionStore+: sessionStore } } },
    },
    // https://docs.gitlab.com/charts/charts/globals#configure-redis-settings
    redis: {
      auth: {
        // Default: `true`
        withEnabled(enabled): { global+: { redis+: { auth+: { enabled: enabled } } } },
      },
      // Authenticate to a managed Redis with a short-lived, rotating token (for example Microsoft Entra) instead of a static password. Requires `scheme: rediss`. Set `user` to the identity's object (principal) ID. https://docs.gitlab.com/charts/charts/globals#redis-credentials-provider
      sentinelAuth: {
        // Default: `false`
        withEnabled(enabled): { global+: { redis+: { sentinelAuth+: { enabled: enabled } } } },
      },
      withAuth(auth): { global+: { redis+: { auth: auth } } },
      // **Note:** This function merges passed data with existing values
      withAuthMixin(auth): { global+: { redis+: { auth+: auth } } },
      // Authenticate to a managed Redis with a short-lived, rotating token (for example Microsoft Entra) instead of a static password. Requires `scheme: rediss`. Set `user` to the identity's object (principal) ID. https://docs.gitlab.com/charts/charts/globals#redis-credentials-provider
      withSentinelAuth(sentinelAuth): { global+: { redis+: { sentinelAuth: sentinelAuth } } },
      // Authenticate to a managed Redis with a short-lived, rotating token (for example Microsoft Entra) instead of a static password. Requires `scheme: rediss`. Set `user` to the identity's object (principal) ID. https://docs.gitlab.com/charts/charts/globals#redis-credentials-provider
      //
      // **Note:** This function merges passed data with existing values
      withSentinelAuthMixin(sentinelAuth): { global+: { redis+: { sentinelAuth+: sentinelAuth } } },
    },
    // https://docs.gitlab.com/charts/charts/globals#configure-registry-settings
    registry: {
      api: {
        // Default: `5000`
        withPort(port): { global+: { registry+: { api+: { port: port } } } },
        // Default: `"http"`
        withProtocol(protocol): { global+: { registry+: { api+: { protocol: protocol } } } },
        // Default: `"registry"`
        withServiceName(serviceName): { global+: { registry+: { api+: { serviceName: serviceName } } } },
      },
      // Container Registry database configuration
      database: {
        withPassword(password): { global+: { registry+: { database+: { password: password } } } },
        // **Note:** This function merges passed data with existing values
        withPasswordMixin(password): { global+: { registry+: { database+: { password+: password } } } },
      },
      redis: {
        cache: {
          withPassword(password): { global+: { registry+: { redis+: { cache+: { password: password } } } } },
          // **Note:** This function merges passed data with existing values
          withPasswordMixin(password): { global+: { registry+: { redis+: { cache+: { password+: password } } } } },
        },
        loadBalancing: {
          withPassword(password): { global+: { registry+: { redis+: { loadBalancing+: { password: password } } } } },
          // **Note:** This function merges passed data with existing values
          withPasswordMixin(password): { global+: { registry+: { redis+: { loadBalancing+: { password+: password } } } } },
        },
        rateLimiting: {
          withPassword(password): { global+: { registry+: { redis+: { rateLimiting+: { password: password } } } } },
          // **Note:** This function merges passed data with existing values
          withPasswordMixin(password): { global+: { registry+: { redis+: { rateLimiting+: { password+: password } } } } },
        },
        withCache(cache): { global+: { registry+: { redis+: { cache: cache } } } },
        // **Note:** This function merges passed data with existing values
        withCacheMixin(cache): { global+: { registry+: { redis+: { cache+: cache } } } },
        withLoadBalancing(loadBalancing): { global+: { registry+: { redis+: { loadBalancing: loadBalancing } } } },
        // **Note:** This function merges passed data with existing values
        withLoadBalancingMixin(loadBalancing): { global+: { registry+: { redis+: { loadBalancing+: loadBalancing } } } },
        withRateLimiting(rateLimiting): { global+: { registry+: { redis+: { rateLimiting: rateLimiting } } } },
        // **Note:** This function merges passed data with existing values
        withRateLimitingMixin(rateLimiting): { global+: { registry+: { redis+: { rateLimiting+: rateLimiting } } } },
      },
      tls: {
        // Default: `false`
        withEnabled(enabled): { global+: { registry+: { tls+: { enabled: enabled } } } },
      },
      withApi(api): { global+: { registry+: { api: api } } },
      // **Note:** This function merges passed data with existing values
      withApiMixin(api): { global+: { registry+: { api+: api } } },
      // Default: `"registry"`
      withBucket(bucket): { global+: { registry+: { bucket: bucket } } },
      withCertificate(certificate): { global+: { registry+: { certificate: certificate } } },
      // **Note:** This function merges passed data with existing values
      withCertificateMixin(certificate): { global+: { registry+: { certificate+: certificate } } },
      // Container Registry database configuration
      withDatabase(database): { global+: { registry+: { database: database } } },
      // Container Registry database configuration
      //
      // **Note:** This function merges passed data with existing values
      withDatabaseMixin(database): { global+: { registry+: { database+: database } } },
      // Settings utilized by other services referencing registry:
      //
      // Default: `true`
      withEnabled(enabled): { global+: { registry+: { enabled: enabled } } },
      withHost(host): { global+: { registry+: { host: host } } },
      withHttpSecret(httpSecret): { global+: { registry+: { httpSecret: httpSecret } } },
      // **Note:** This function merges passed data with existing values
      withHttpSecretMixin(httpSecret): { global+: { registry+: { httpSecret+: httpSecret } } },
      withNotificationSecret(notificationSecret): { global+: { registry+: { notificationSecret: notificationSecret } } },
      // **Note:** This function merges passed data with existing values
      withNotificationSecretMixin(notificationSecret): { global+: { registry+: { notificationSecret+: notificationSecret } } },
      // https://docs.docker.com/registry/notifications/#configuration
      withNotifications(notifications): { global+: { registry+: { notifications: notifications } } },
      // https://docs.docker.com/registry/notifications/#configuration
      //
      // **Note:** This function merges passed data with existing values
      withNotificationsMixin(notifications): { global+: { registry+: { notifications+: notifications } } },
      withRedis(redis): { global+: { registry+: { redis: redis } } },
      // **Note:** This function merges passed data with existing values
      withRedisMixin(redis): { global+: { registry+: { redis+: redis } } },
      withTls(tls): { global+: { registry+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { global+: { registry+: { tls+: tls } } },
      // Default: `"gitlab-issuer"`
      withTokenIssuer(tokenIssuer): { global+: { registry+: { tokenIssuer: tokenIssuer } } },
    },
    // GitLab Runner Secret created according to https://docs.gitlab.com/charts/installation/secrets#gitlab-runner-secret If allowing shared-secrets generation, this is OPTIONAL.
    runner: {
      withRegistrationToken(registrationToken): { global+: { runner+: { registrationToken: registrationToken } } },
      // **Note:** This function merges passed data with existing values
      withRegistrationTokenMixin(registrationToken): { global+: { runner+: { registrationToken+: registrationToken } } },
    },
    // Global Service Annotations and Labels
    service: {
      withAnnotations(annotations): { global+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { global+: { service+: { annotations+: annotations } } },
      withLabels(labels): { global+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { global+: { service+: { labels+: labels } } },
    },
    // https://docs.gitlab.com/charts/charts/globals#service-accounts
    serviceAccount: {
      withAnnotations(annotations): { global+: { serviceAccount+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { global+: { serviceAccount+: { annotations+: annotations } } },
      // Default: `false`
      withAutomountServiceAccountToken(automountServiceAccountToken): { global+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Default: `true`
      withCreate(create): { global+: { serviceAccount+: { create: create } } },
      // Default: `false`
      withEnabled(enabled): { global+: { serviceAccount+: { enabled: enabled } } },
    },
    // https://docs.gitlab.com/charts/charts/globals#configure-gitlab-shell
    shell: {
      // https://docs.gitlab.com/charts/charts/globals#tcp-proxy-protocol
      tcp: {
        // Default: `false`
        withProxyProtocol(proxyProtocol): { global+: { shell+: { tcp+: { proxyProtocol: proxyProtocol } } } },
      },
      withAuthToken(authToken): { global+: { shell+: { authToken: authToken } } },
      // **Note:** This function merges passed data with existing values
      withAuthTokenMixin(authToken): { global+: { shell+: { authToken+: authToken } } },
      withHostKeys(hostKeys): { global+: { shell+: { hostKeys: hostKeys } } },
      // **Note:** This function merges passed data with existing values
      withHostKeysMixin(hostKeys): { global+: { shell+: { hostKeys+: hostKeys } } },
      // https://docs.gitlab.com/charts/charts/globals#tcp-proxy-protocol
      withTcp(tcp): { global+: { shell+: { tcp: tcp } } },
      // https://docs.gitlab.com/charts/charts/globals#tcp-proxy-protocol
      //
      // **Note:** This function merges passed data with existing values
      withTcpMixin(tcp): { global+: { shell+: { tcp+: tcp } } },
    },
    // https://docs.gitlab.com/charts/charts/globals#outgoing-email Outgoing email server settings
    smtp: {
      // https://docs.gitlab.com/charts/installation/secrets#smtp-password
      password: {
        // Default: `"password"`
        withKey(key): { global+: { smtp+: { password+: { key: key } } } },
        // Default: `""`
        withSecret(secret): { global+: { smtp+: { password+: { secret: secret } } } },
      },
      userNameSecret: {
        // Default: `"username"`
        withKey(key): { global+: { smtp+: { user_name_secret+: { key: key } } } },
        // Default: `""`
        withSecret(secret): { global+: { smtp+: { user_name_secret+: { secret: secret } } } },
      },
      // Default: `"smtp.mailgun.org"`
      withAddress(address): { global+: { smtp+: { address: address } } },
      // Default: `"plain"`
      withAuthentication(authentication): { global+: { smtp+: { authentication: authentication } } },
      // Default: `false`
      withEnabled(enabled): { global+: { smtp+: { enabled: enabled } } },
      // Default: `30`
      withOpenTimeout(openTimeout): { global+: { smtp+: { open_timeout: openTimeout } } },
      // Default: `"peer"`
      withOpensslVerifyMode(opensslVerifyMode): { global+: { smtp+: { openssl_verify_mode: opensslVerifyMode } } },
      // https://docs.gitlab.com/charts/installation/secrets#smtp-password
      withPassword(password): { global+: { smtp+: { password: password } } },
      // https://docs.gitlab.com/charts/installation/secrets#smtp-password
      //
      // **Note:** This function merges passed data with existing values
      withPasswordMixin(password): { global+: { smtp+: { password+: password } } },
      // Default: `false`
      withPool(pool): { global+: { smtp+: { pool: pool } } },
      // Default: `2525`
      withPort(port): { global+: { smtp+: { port: port } } },
      // Default: `60`
      withReadTimeout(readTimeout): { global+: { smtp+: { read_timeout: readTimeout } } },
      // Default: `false`
      withStarttlsAuto(starttlsAuto): { global+: { smtp+: { starttls_auto: starttlsAuto } } },
      // Default: `""`
      withUserName(userName): { global+: { smtp+: { user_name: userName } } },
      withUserNameSecret(userNameSecret): { global+: { smtp+: { user_name_secret: userNameSecret } } },
      // **Note:** This function merges passed data with existing values
      withUserNameSecretMixin(userNameSecret): { global+: { smtp+: { user_name_secret+: userNameSecret } } },
    },
    // https://docs.gitlab.com/charts/charts/globals/#tracing
    tracing: {
      connection: {
        // Default: `""`
        withString(string): { global+: { tracing+: { connection+: { string: string } } } },
      },
      withConnection(connection): { global+: { tracing+: { connection: connection } } },
      // **Note:** This function merges passed data with existing values
      withConnectionMixin(connection): { global+: { tracing+: { connection+: connection } } },
      // Default: `""`
      withUrlTemplate(urlTemplate): { global+: { tracing+: { urlTemplate: urlTemplate } } },
    },
    traefik: {
      // newer apiVersion: "traefik.io/v1alpha1"
      //
      // Default: `""`
      withApiVersion(apiVersion): { global+: { traefik+: { apiVersion: apiVersion } } },
    },
    // https://docs.gitlab.com/charts/charts/globals#configure-webservice
    webservice: {
      // Default: `60`
      withWorkerTimeout(workerTimeout): { global+: { webservice+: { workerTimeout: workerTimeout } } },
    },
    withAffinity(affinity): { global+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { global+: { affinity+: affinity } },
    // Default: `"soft"`
    withAntiAffinity(antiAffinity): { global+: { antiAffinity: antiAffinity } },
    // https://docs.gitlab.com/charts/charts/globals#configure-appconfig-settings Rails based portions of this chart share many settings
    withAppConfig(appConfig): { global+: { appConfig: appConfig } },
    // https://docs.gitlab.com/charts/charts/globals#configure-appconfig-settings Rails based portions of this chart share many settings
    //
    // **Note:** This function merges passed data with existing values
    withAppConfigMixin(appConfig): { global+: { appConfig+: appConfig } },
    // https://docs.gitlab.com/charts/charts/globals#application-resource
    withApplication(application): { global+: { application: application } },
    // https://docs.gitlab.com/charts/charts/globals#application-resource
    //
    // **Note:** This function merges passed data with existing values
    withApplicationMixin(application): { global+: { application+: application } },
    // Override the API version to use for CronJob
    withBatch(batch): { global+: { batch: batch } },
    // Override the API version to use for CronJob
    //
    // **Note:** This function merges passed data with existing values
    withBatchMixin(batch): { global+: { batch+: batch } },
    // https://docs.gitlab.com/charts/charts/globals#custom-certificate-authorities configuration of certificates container & custom CA injection
    withCertificates(certificates): { global+: { certificates: certificates } },
    // https://docs.gitlab.com/charts/charts/globals#custom-certificate-authorities configuration of certificates container & custom CA injection
    //
    // **Note:** This function merges passed data with existing values
    withCertificatesMixin(certificates): { global+: { certificates+: certificates } },
    // The cluster domain of the Kubernetes cluster, as configured in kubelet. When set, internal Service addresses are templated as fully qualified names (`<service>.<namespace>.svc.<clusterDomain>`), which do not depend on the pod DNS search list. When empty, the partial name `<service>.<namespace>.svc` is used. To resolve these addresses in a single lookup, also lower `ndots` above. https://docs.gitlab.com/charts/charts/globals#cluster-domain
    //
    // Default: `""`
    withClusterDomain(clusterDomain): { global+: { clusterDomain: clusterDomain } },
    withCommon(common): { global+: { common: common } },
    // **Note:** This function merges passed data with existing values
    withCommonMixin(common): { global+: { common+: common } },
    // Global Deployment Annotations
    withDeployment(deployment): { global+: { deployment: deployment } },
    // Global Deployment Annotations
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentMixin(deployment): { global+: { deployment+: deployment } },
    // Pod-level DNS configuration applied to all GitLab components by default. May be overridden per-component by setting `dnsConfig` at the sub-chart level. https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config
    withDnsConfig(dnsConfig): { global+: { dnsConfig: dnsConfig } },
    // Pod-level DNS configuration applied to all GitLab components by default. May be overridden per-component by setting `dnsConfig` at the sub-chart level. https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { global+: { dnsConfig+: dnsConfig } },
    // https://docs.gitlab.com/charts/installation/deployment#deploy-the-community-edition
    //
    // Default: `"ee"`
    withEdition(edition): { global+: { edition: edition } },
    // https://docs.gitlab.com/charts/charts/globals#outgoing-email Email persona used in email sent by GitLab
    withEmail(email): { global+: { email: email } },
    // https://docs.gitlab.com/charts/charts/globals#outgoing-email Email persona used in email sent by GitLab
    //
    // **Note:** This function merges passed data with existing values
    withEmailMixin(email): { global+: { email+: email } },
    // https://docs.gitlab.com/charts/charts/globals
    withExtraEnv(extraEnv): { global+: { extraEnv: extraEnv } },
    // https://docs.gitlab.com/charts/charts/globals
    withExtraEnvFrom(extraEnvFrom): { global+: { extraEnvFrom: extraEnvFrom } },
    // https://docs.gitlab.com/charts/charts/globals
    //
    // **Note:** This function merges passed data with existing values
    withExtraEnvFromMixin(extraEnvFrom): { global+: { extraEnvFrom+: extraEnvFrom } },
    // https://docs.gitlab.com/charts/charts/globals
    //
    // **Note:** This function merges passed data with existing values
    withExtraEnvMixin(extraEnv): { global+: { extraEnv+: extraEnv } },
    withGatewayApi(gatewayApi): { global+: { gatewayApi: gatewayApi } },
    // **Note:** This function merges passed data with existing values
    withGatewayApiMixin(gatewayApi): { global+: { gatewayApi+: gatewayApi } },
    // https://docs.gitlab.com/charts/advanced/geo/
    withGeo(geo): { global+: { geo: geo } },
    // https://docs.gitlab.com/charts/advanced/geo/
    //
    // **Note:** This function merges passed data with existing values
    withGeoMixin(geo): { global+: { geo+: geo } },
    // https://docs.gitlab.com/charts/charts/globals#configure-gitaly-settings
    withGitaly(gitaly): { global+: { gitaly: gitaly } },
    // https://docs.gitlab.com/charts/charts/globals#configure-gitaly-settings
    //
    // **Note:** This function merges passed data with existing values
    withGitalyMixin(gitaly): { global+: { gitaly+: gitaly } },
    withGitlab(gitlab): { global+: { gitlab: gitlab } },
    withGitlabBase(gitlabBase): { global+: { gitlabBase: gitlabBase } },
    // **Note:** This function merges passed data with existing values
    withGitlabBaseMixin(gitlabBase): { global+: { gitlabBase+: gitlabBase } },
    // **Note:** This function merges passed data with existing values
    withGitlabMixin(gitlab): { global+: { gitlab+: gitlab } },
    // https://docs.gitlab.com/charts/charts/globals#gitlab-version
    //
    // Default: `"19.7.0"`
    withGitlabVersion(gitlabVersion): { global+: { gitlabVersion: gitlabVersion } },
    // https://docs.gitlab.com/charts/charts/globals#configure-host-settings
    withHosts(hosts): { global+: { hosts: hosts } },
    // https://docs.gitlab.com/charts/charts/globals#configure-host-settings
    //
    // **Note:** This function merges passed data with existing values
    withHostsMixin(hosts): { global+: { hosts+: hosts } },
    // Override the API version to use for HorizontalPodAutoscaler
    withHpa(hpa): { global+: { hpa: hpa } },
    // Override the API version to use for HorizontalPodAutoscaler
    //
    // **Note:** This function merges passed data with existing values
    withHpaMixin(hpa): { global+: { hpa+: hpa } },
    withImage(image): { global+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { global+: { image+: image } },
    // https://docs.gitlab.com/charts/charts/globals#configure-ingress-settings
    withIngress(ingress): { global+: { ingress: ingress } },
    // https://docs.gitlab.com/charts/charts/globals#configure-ingress-settings
    //
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { global+: { ingress+: ingress } },
    // Initial root password for this GitLab installation Secret created according to https://docs.gitlab.com/charts/installation/secrets#initial-root-password If allowing shared-secrets generation, this is OPTIONAL.
    withInitialRootPassword(initialRootPassword): { global+: { initialRootPassword: initialRootPassword } },
    // Initial root password for this GitLab installation Secret created according to https://docs.gitlab.com/charts/installation/secrets#initial-root-password If allowing shared-secrets generation, this is OPTIONAL.
    //
    // **Note:** This function merges passed data with existing values
    withInitialRootPasswordMixin(initialRootPassword): { global+: { initialRootPassword+: initialRootPassword } },
    // https://docs.gitlab.com/charts/charts/globals/#jobs
    withJob(job): { global+: { job: job } },
    // https://docs.gitlab.com/charts/charts/globals/#jobs
    //
    // **Note:** This function merges passed data with existing values
    withJobMixin(job): { global+: { job+: job } },
    // https://docs.gitlab.com/charts/charts/gitlab/kas/
    withKas(kas): { global+: { kas: kas } },
    // https://docs.gitlab.com/charts/charts/gitlab/kas/
    //
    // **Note:** This function merges passed data with existing values
    withKasMixin(kas): { global+: { kas+: kas } },
    // Enable KEDA globally (https://keda.sh/)
    withKeda(keda): { global+: { keda: keda } },
    // Enable KEDA globally (https://keda.sh/)
    //
    // **Note:** This function merges passed data with existing values
    withKedaMixin(keda): { global+: { keda+: keda } },
    // kubectl image used by hooks to carry out specific jobs
    withKubectl(kubectl): { global+: { kubectl: kubectl } },
    // kubectl image used by hooks to carry out specific jobs
    //
    // **Note:** This function merges passed data with existing values
    withKubectlMixin(kubectl): { global+: { kubectl+: kubectl } },
    // Override enablement of ServiceMonitor and PodMonitor objects.
    withMonitoring(monitoring): { global+: { monitoring: monitoring } },
    // Override enablement of ServiceMonitor and PodMonitor objects.
    //
    // **Note:** This function merges passed data with existing values
    withMonitoringMixin(monitoring): { global+: { monitoring+: monitoring } },
    withNodeAffinity(nodeAffinity): { global+: { nodeAffinity: nodeAffinity } },
    withOauth(oauth): { global+: { oauth: oauth } },
    // **Note:** This function merges passed data with existing values
    withOauthMixin(oauth): { global+: { oauth+: oauth } },
    // https://docs.gitlab.com/ci/secrets/ Experimental, unsupported
    withOpenbao(openbao): { global+: { openbao: openbao } },
    // https://docs.gitlab.com/ci/secrets/ Experimental, unsupported
    //
    // **Note:** This function merges passed data with existing values
    withOpenbaoMixin(openbao): { global+: { openbao+: openbao } },
    withPages(pages): { global+: { pages: pages } },
    // **Note:** This function merges passed data with existing values
    withPagesMixin(pages): { global+: { pages+: pages } },
    // Override the API version to use for PodDisruptionBudget
    withPdb(pdb): { global+: { pdb: pdb } },
    // Override the API version to use for PodDisruptionBudget
    //
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { global+: { pdb+: pdb } },
    // Supplemental Pod labels. Will not be used for selectors.
    withPod(pod): { global+: { pod: pod } },
    // Supplemental Pod labels. Will not be used for selectors.
    //
    // **Note:** This function merges passed data with existing values
    withPodMixin(pod): { global+: { pod+: pod } },
    withPraefect(praefect): { global+: { praefect: praefect } },
    // **Note:** This function merges passed data with existing values
    withPraefectMixin(praefect): { global+: { praefect+: praefect } },
    // Priority class assigned to pods, may be overridden for individual components https://kubernetes.io/docs/concepts/scheduling-eviction/pod-priority-preemption/
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { global+: { priorityClassName: priorityClassName } },
    // https://docs.gitlab.com/charts/charts/globals#configure-postgresql-settings
    withPsql(psql): { global+: { psql: psql } },
    // https://docs.gitlab.com/charts/charts/globals#configure-postgresql-settings
    //
    // **Note:** This function merges passed data with existing values
    withPsqlMixin(psql): { global+: { psql+: psql } },
    // Rails generic setting, applicable to all Rails-based containers
    withRails(rails): { global+: { rails: rails } },
    // Rails generic setting, applicable to all Rails-based containers
    //
    // **Note:** This function merges passed data with existing values
    withRailsMixin(rails): { global+: { rails+: rails } },
    // Rails application secrets Secret created according to https://docs.gitlab.com/charts/installation/secrets#gitlab-rails-secret If allowing shared-secrets generation, this is OPTIONAL.
    withRailsSecrets(railsSecrets): { global+: { railsSecrets: railsSecrets } },
    // Rails application secrets Secret created according to https://docs.gitlab.com/charts/installation/secrets#gitlab-rails-secret If allowing shared-secrets generation, this is OPTIONAL.
    //
    // **Note:** This function merges passed data with existing values
    withRailsSecretsMixin(railsSecrets): { global+: { railsSecrets+: railsSecrets } },
    // https://docs.gitlab.com/charts/charts/globals#configure-redis-settings
    withRedis(redis): { global+: { redis: redis } },
    // https://docs.gitlab.com/charts/charts/globals#configure-redis-settings
    //
    // **Note:** This function merges passed data with existing values
    withRedisMixin(redis): { global+: { redis+: redis } },
    // https://docs.gitlab.com/charts/charts/globals#configure-registry-settings
    withRegistry(registry): { global+: { registry: registry } },
    // https://docs.gitlab.com/charts/charts/globals#configure-registry-settings
    //
    // **Note:** This function merges passed data with existing values
    withRegistryMixin(registry): { global+: { registry+: registry } },
    // GitLab Runner Secret created according to https://docs.gitlab.com/charts/installation/secrets#gitlab-runner-secret If allowing shared-secrets generation, this is OPTIONAL.
    withRunner(runner): { global+: { runner: runner } },
    // GitLab Runner Secret created according to https://docs.gitlab.com/charts/installation/secrets#gitlab-runner-secret If allowing shared-secrets generation, this is OPTIONAL.
    //
    // **Note:** This function merges passed data with existing values
    withRunnerMixin(runner): { global+: { runner+: runner } },
    // Global Service Annotations and Labels
    withService(service): { global+: { service: service } },
    // https://docs.gitlab.com/charts/charts/globals#service-accounts
    withServiceAccount(serviceAccount): { global+: { serviceAccount: serviceAccount } },
    // https://docs.gitlab.com/charts/charts/globals#service-accounts
    //
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { global+: { serviceAccount+: serviceAccount } },
    // Global Service Annotations and Labels
    //
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { global+: { service+: service } },
    // https://docs.gitlab.com/charts/charts/globals#configure-gitlab-shell
    withShell(shell): { global+: { shell: shell } },
    // https://docs.gitlab.com/charts/charts/globals#configure-gitlab-shell
    //
    // **Note:** This function merges passed data with existing values
    withShellMixin(shell): { global+: { shell+: shell } },
    // https://docs.gitlab.com/charts/charts/globals#outgoing-email Outgoing email server settings
    withSmtp(smtp): { global+: { smtp: smtp } },
    // https://docs.gitlab.com/charts/charts/globals#outgoing-email Outgoing email server settings
    //
    // **Note:** This function merges passed data with existing values
    withSmtpMixin(smtp): { global+: { smtp+: smtp } },
    // Timezone for containers.
    //
    // Default: `"UTC"`
    withTimeZone(timeZone): { global+: { time_zone: timeZone } },
    // https://docs.gitlab.com/charts/charts/globals/#tracing
    withTracing(tracing): { global+: { tracing: tracing } },
    // https://docs.gitlab.com/charts/charts/globals/#tracing
    //
    // **Note:** This function merges passed data with existing values
    withTracingMixin(tracing): { global+: { tracing+: tracing } },
    withTraefik(traefik): { global+: { traefik: traefik } },
    // **Note:** This function merges passed data with existing values
    withTraefikMixin(traefik): { global+: { traefik+: traefik } },
    // https://docs.gitlab.com/charts/charts/globals#configure-webservice
    withWebservice(webservice): { global+: { webservice: webservice } },
    // https://docs.gitlab.com/charts/charts/globals#configure-webservice
    //
    // **Note:** This function merges passed data with existing values
    withWebserviceMixin(webservice): { global+: { webservice+: webservice } },
    // https://docs.gitlab.com/charts/charts/globals#configure-workhorse-settings Global settings related to Workhorse
    withWorkhorse(workhorse): { global+: { workhorse: workhorse } },
    // https://docs.gitlab.com/charts/charts/globals#configure-workhorse-settings Global settings related to Workhorse
    //
    // **Note:** This function merges passed data with existing values
    withWorkhorseMixin(workhorse): { global+: { workhorse+: workhorse } },
    withWorkspaces(workspaces): { global+: { workspaces: workspaces } },
    // **Note:** This function merges passed data with existing values
    withWorkspacesMixin(workspaces): { global+: { workspaces+: workspaces } },
    withZoekt(zoekt): { global+: { zoekt: zoekt } },
    // **Note:** This function merges passed data with existing values
    withZoektMixin(zoekt): { global+: { zoekt+: zoekt } },
    // https://docs.gitlab.com/charts/charts/globals#configure-workhorse-settings Global settings related to Workhorse
    workhorse: {
      // https://docs.gitlab.com/charts/installation/secrets#gitlab-workhorse-secret
      tls: {
        // Default: `false`
        withEnabled(enabled): { global+: { workhorse+: { tls+: { enabled: enabled } } } },
      },
      // Default: `"webservice-default"`
      withServiceName(serviceName): { global+: { workhorse+: { serviceName: serviceName } } },
      // https://docs.gitlab.com/charts/installation/secrets#gitlab-workhorse-secret
      withTls(tls): { global+: { workhorse+: { tls: tls } } },
      // https://docs.gitlab.com/charts/installation/secrets#gitlab-workhorse-secret
      //
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { global+: { workhorse+: { tls+: tls } } },
    },
    workspaces: {
      // If workspaces is enabled, you must provide a hostname under global.hosts
      //
      // Default: `false`
      withEnabled(enabled): { global+: { workspaces+: { enabled: enabled } } },
    },
    zoekt: {
      indexer: {
        withInternalApi(internalApi): { global+: { zoekt+: { indexer+: { internalApi: internalApi } } } },
        // **Note:** This function merges passed data with existing values
        withInternalApiMixin(internalApi): { global+: { zoekt+: { indexer+: { internalApi+: internalApi } } } },
      },
      withIndexer(indexer): { global+: { zoekt+: { indexer: indexer } } },
      // **Note:** This function merges passed data with existing values
      withIndexerMixin(indexer): { global+: { zoekt+: { indexer+: indexer } } },
    },
  },
  haproxy: {
    controller: {
      // Transforms each element using the function f.
      mapExtraArgs(f): { haproxy+: { controller+: { extraArgs: std.map(f, super.extraArgs) } } },
      service: {
        enablePorts: {
          // Disable QUIC (UDP based) because LoadBalancer Services do not support UDP/TCP at the same time.
          //
          // Default: `false`
          withQuic(quic): { haproxy+: { controller+: { service+: { enablePorts+: { quic: quic } } } } },
        },
        // Transforms each element using the function f.
        mapTcpPorts(f): { haproxy+: { controller+: { service+: { tcpPorts: std.map(f, super.tcpPorts) } } } },
        // Transforms the element whose `name` matches using transformFunc.
        mapTcpPortsByName(name, transformFunc): { haproxy+: { controller+: { service+: { tcpPorts: [if c.name == name then transformFunc(c) else c for c in super.tcpPorts] } } } },
        // Helpers to construct a single item of `tcpPorts`.
        tcpPorts: {
          // Default: `"ssh"`
          withName(name): { name: name },
          // Default: `22`
          withPort(port): { port: port },
          // Default: `22`
          withTargetPort(targetPort): { targetPort: targetPort },
        },
        withEnablePorts(enablePorts): { haproxy+: { controller+: { service+: { enablePorts: enablePorts } } } },
        // **Note:** This function merges passed data with existing values
        withEnablePortsMixin(enablePorts): { haproxy+: { controller+: { service+: { enablePorts+: enablePorts } } } },
        withTcpPorts(tcpPorts): { haproxy+: { controller+: { service+: { tcpPorts: if std.isArray(v=tcpPorts) then tcpPorts else [tcpPorts] } } } },
        // **Note:** This function appends passed data to existing values
        withTcpPortsMixin(tcpPorts): { haproxy+: { controller+: { service+: { tcpPorts+: if std.isArray(v=tcpPorts) then tcpPorts else [tcpPorts] } } } },
        // Default: `"LoadBalancer"`
        withType(type): { haproxy+: { controller+: { service+: { type: type } } } },
      },
      withExtraArgs(extraArgs): { haproxy+: { controller+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } } },
      // **Note:** This function appends passed data to existing values
      withExtraArgsMixin(extraArgs): { haproxy+: { controller+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } } },
      withService(service): { haproxy+: { controller+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { haproxy+: { controller+: { service+: service } } },
    },
    withController(controller): { haproxy+: { controller: controller } },
    // **Note:** This function merges passed data with existing values
    withControllerMixin(controller): { haproxy+: { controller+: controller } },
    // Default: `false`
    withInstall(install): { haproxy+: { install: install } },
  },
  // https://docs.gitlab.com/charts/charts/nginx/ https://docs.gitlab.com/charts/architecture/decisions#nginx-ingress Installation & configuration of charts/ingress-nginx:
  nginxIngress: {
    controller: {
      addHeaders: {
        // Default: `"strict-origin-when-cross-origin"`
        withReferrerPolicy(referrerPolicy): { 'nginx-ingress'+: { controller+: { addHeaders+: { 'Referrer-Policy': referrerPolicy } } } },
      },
      admissionWebhooks: {
        // Default: `false`
        withEnabled(enabled): { 'nginx-ingress'+: { controller+: { admissionWebhooks+: { enabled: enabled } } } },
      },
      config: {
        // Default: `"load_module,lua_package,_by_lua,location,root,proxy_pass,serviceaccount,{,},',\""`
        withAnnotationValueWordBlocklist(annotationValueWordBlocklist): { 'nginx-ingress'+: { controller+: { config+: { 'annotation-value-word-blocklist': annotationValueWordBlocklist } } } },
        // Default: `"true"`
        withHsts(hsts): { 'nginx-ingress'+: { controller+: { config+: { hsts: hsts } } } },
        // Default: `"false"`
        withHstsIncludeSubdomains(hstsIncludeSubdomains): { 'nginx-ingress'+: { controller+: { config+: { 'hsts-include-subdomains': hstsIncludeSubdomains } } } },
        // Default: `"63072000"`
        withHstsMaxAge(hstsMaxAge): { 'nginx-ingress'+: { controller+: { config+: { 'hsts-max-age': hstsMaxAge } } } },
        // Default: `"256"`
        withServerNameHashBucketSize(serverNameHashBucketSize): { 'nginx-ingress'+: { controller+: { config+: { 'server-name-hash-bucket-size': serverNameHashBucketSize } } } },
        // Default: `"false"`
        withServerTokens(serverTokens): { 'nginx-ingress'+: { controller+: { config+: { 'server-tokens': serverTokens } } } },
        // Default: `"ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECD...`
        withSslCiphers(sslCiphers): { 'nginx-ingress'+: { controller+: { config+: { 'ssl-ciphers': sslCiphers } } } },
        // Default: `"TLSv1.3 TLSv1.2"`
        withSslProtocols(sslProtocols): { 'nginx-ingress'+: { controller+: { config+: { 'ssl-protocols': sslProtocols } } } },
        // Configure smaller defaults for upstream-keepalive-*, see https://kubernetes.github.io/ingress-nginx/user-guide/nginx-configuration
        //
        // Default: `100`
        withUpstreamKeepaliveConnections(upstreamKeepaliveConnections): { 'nginx-ingress'+: { controller+: { config+: { 'upstream-keepalive-connections': upstreamKeepaliveConnections } } } },
        // 1000 requests per connection, before recycling
        //
        // Default: `1000`
        withUpstreamKeepaliveRequests(upstreamKeepaliveRequests): { 'nginx-ingress'+: { controller+: { config+: { 'upstream-keepalive-requests': upstreamKeepaliveRequests } } } },
        // 30 second limit for connection reuse
        //
        // Default: `"30s"`
        withUpstreamKeepaliveTime(upstreamKeepaliveTime): { 'nginx-ingress'+: { controller+: { config+: { 'upstream-keepalive-time': upstreamKeepaliveTime } } } },
        // 5 second timeout to hold open idle connections
        //
        // Default: `5`
        withUpstreamKeepaliveTimeout(upstreamKeepaliveTimeout): { 'nginx-ingress'+: { controller+: { config+: { 'upstream-keepalive-timeout': upstreamKeepaliveTimeout } } } },
        // Default: `"true"`
        withUseHttp2(useHttp2): { 'nginx-ingress'+: { controller+: { config+: { 'use-http2': useHttp2 } } } },
      },
      image: {
        // Default: `"sha256:11b2c6a89d8f47965d93f055d80bb101c9b7a77e74378f33397437cb72acb7a9"`
        withDigest(digest): { 'nginx-ingress'+: { controller+: { image+: { digest: digest } } } },
        // Default: `"gitlab-org/cloud-native/charts/gitlab-ingress-nginx/controller"`
        withImage(image): { 'nginx-ingress'+: { controller+: { image+: { image: image } } } },
        // Default: `"registry.gitlab.com"`
        withRegistry(registry): { 'nginx-ingress'+: { controller+: { image+: { registry: registry } } } },
        // Default: `"v1.15.20-gitlab.0"`
        withTag(tag): { 'nginx-ingress'+: { controller+: { image+: { tag: tag } } } },
      },
      ingressClassResource: {
        // Default: `"{{ include \"ingress.class.name\" $ | quote }}"`
        withName(name): { 'nginx-ingress'+: { controller+: { ingressClassResource+: { name: name } } } },
      },
      metrics: {
        service: {
          annotations: {
            // Default: `"10254"`
            withGitlabComPrometheusPort(gitlabComPrometheusPort): { 'nginx-ingress'+: { controller+: { metrics+: { service+: { annotations+: { 'gitlab.com/prometheus_port': gitlabComPrometheusPort } } } } } },
            // Default: `"true"`
            withGitlabComPrometheusScrape(gitlabComPrometheusScrape): { 'nginx-ingress'+: { controller+: { metrics+: { service+: { annotations+: { 'gitlab.com/prometheus_scrape': gitlabComPrometheusScrape } } } } } },
            // Default: `"10254"`
            withPrometheusIoPort(prometheusIoPort): { 'nginx-ingress'+: { controller+: { metrics+: { service+: { annotations+: { 'prometheus.io/port': prometheusIoPort } } } } } },
            // Default: `"true"`
            withPrometheusIoScrape(prometheusIoScrape): { 'nginx-ingress'+: { controller+: { metrics+: { service+: { annotations+: { 'prometheus.io/scrape': prometheusIoScrape } } } } } },
          },
          withAnnotations(annotations): { 'nginx-ingress'+: { controller+: { metrics+: { service+: { annotations: annotations } } } } },
          // **Note:** This function merges passed data with existing values
          withAnnotationsMixin(annotations): { 'nginx-ingress'+: { controller+: { metrics+: { service+: { annotations+: annotations } } } } },
        },
        // Default: `true`
        withEnabled(enabled): { 'nginx-ingress'+: { controller+: { metrics+: { enabled: enabled } } } },
        withService(service): { 'nginx-ingress'+: { controller+: { metrics+: { service: service } } } },
        // **Note:** This function merges passed data with existing values
        withServiceMixin(service): { 'nginx-ingress'+: { controller+: { metrics+: { service+: service } } } },
      },
      podSecurityContext: {
        seccompProfile: {
          // Default: `"RuntimeDefault"`
          withType(type): { 'nginx-ingress'+: { controller+: { podSecurityContext+: { seccompProfile+: { type: type } } } } },
        },
        withSeccompProfile(seccompProfile): { 'nginx-ingress'+: { controller+: { podSecurityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { 'nginx-ingress'+: { controller+: { podSecurityContext+: { seccompProfile+: seccompProfile } } } },
      },
      publishService: {
        // Default: `true`
        withEnabled(enabled): { 'nginx-ingress'+: { controller+: { publishService+: { enabled: enabled } } } },
      },
      resources: {
        requests: {
          // Default: `"100m"`
          withCpu(cpu): { 'nginx-ingress'+: { controller+: { resources+: { requests+: { cpu: cpu } } } } },
          // Default: `"100Mi"`
          withMemory(memory): { 'nginx-ingress'+: { controller+: { resources+: { requests+: { memory: memory } } } } },
        },
        withRequests(requests): { 'nginx-ingress'+: { controller+: { resources+: { requests: requests } } } },
        // **Note:** This function merges passed data with existing values
        withRequestsMixin(requests): { 'nginx-ingress'+: { controller+: { resources+: { requests+: requests } } } },
      },
      scope: {
        // Default: `true`
        withEnabled(enabled): { 'nginx-ingress'+: { controller+: { scope+: { enabled: enabled } } } },
      },
      service: {
        internal: {
          // Default: `false`
          withAppProtocol(appProtocol): { 'nginx-ingress'+: { controller+: { service+: { internal+: { appProtocol: appProtocol } } } } },
        },
        // Transforms each element using the function f.
        mapIpFamilies(f): { 'nginx-ingress'+: { controller+: { service+: { ipFamilies: std.map(f, super.ipFamilies) } } } },
        // Default: `false`
        withAppProtocol(appProtocol): { 'nginx-ingress'+: { controller+: { service+: { appProtocol: appProtocol } } } },
        // Default: `"Local"`
        withExternalTrafficPolicy(externalTrafficPolicy): { 'nginx-ingress'+: { controller+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } } },
        withInternal(internal): { 'nginx-ingress'+: { controller+: { service+: { internal: internal } } } },
        // **Note:** This function merges passed data with existing values
        withInternalMixin(internal): { 'nginx-ingress'+: { controller+: { service+: { internal+: internal } } } },
        // Configure no IP families to delegate assignment to controller based on cluster config.
        withIpFamilies(ipFamilies): { 'nginx-ingress'+: { controller+: { service+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } } },
        // Configure no IP families to delegate assignment to controller based on cluster config.
        //
        // **Note:** This function appends passed data to existing values
        withIpFamiliesMixin(ipFamilies): { 'nginx-ingress'+: { controller+: { service+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } } },
        // Default: `"PreferDualStack"`
        withIpFamilyPolicy(ipFamilyPolicy): { 'nginx-ingress'+: { controller+: { service+: { ipFamilyPolicy: ipFamilyPolicy } } } },
      },
      withAddHeaders(addHeaders): { 'nginx-ingress'+: { controller+: { addHeaders: addHeaders } } },
      // **Note:** This function merges passed data with existing values
      withAddHeadersMixin(addHeaders): { 'nginx-ingress'+: { controller+: { addHeaders+: addHeaders } } },
      withAdmissionWebhooks(admissionWebhooks): { 'nginx-ingress'+: { controller+: { admissionWebhooks: admissionWebhooks } } },
      // **Note:** This function merges passed data with existing values
      withAdmissionWebhooksMixin(admissionWebhooks): { 'nginx-ingress'+: { controller+: { admissionWebhooks+: admissionWebhooks } } },
      withConfig(config): { 'nginx-ingress'+: { controller+: { config: config } } },
      // **Note:** This function merges passed data with existing values
      withConfigMixin(config): { 'nginx-ingress'+: { controller+: { config+: config } } },
      // Default: `"ingress-controller-leader"`
      withElectionID(electionID): { 'nginx-ingress'+: { controller+: { electionID: electionID } } },
      withImage(image): { 'nginx-ingress'+: { controller+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { 'nginx-ingress'+: { controller+: { image+: image } } },
      // Default: `false`
      withIngressClassByName(ingressClassByName): { 'nginx-ingress'+: { controller+: { ingressClassByName: ingressClassByName } } },
      withIngressClassResource(ingressClassResource): { 'nginx-ingress'+: { controller+: { ingressClassResource: ingressClassResource } } },
      // **Note:** This function merges passed data with existing values
      withIngressClassResourceMixin(ingressClassResource): { 'nginx-ingress'+: { controller+: { ingressClassResource+: ingressClassResource } } },
      withMetrics(metrics): { 'nginx-ingress'+: { controller+: { metrics: metrics } } },
      // **Note:** This function merges passed data with existing values
      withMetricsMixin(metrics): { 'nginx-ingress'+: { controller+: { metrics+: metrics } } },
      // Default: `1`
      withMinAvailable(minAvailable): { 'nginx-ingress'+: { controller+: { minAvailable: minAvailable } } },
      withPodSecurityContext(podSecurityContext): { 'nginx-ingress'+: { controller+: { podSecurityContext: podSecurityContext } } },
      // **Note:** This function merges passed data with existing values
      withPodSecurityContextMixin(podSecurityContext): { 'nginx-ingress'+: { controller+: { podSecurityContext+: podSecurityContext } } },
      withPublishService(publishService): { 'nginx-ingress'+: { controller+: { publishService: publishService } } },
      // **Note:** This function merges passed data with existing values
      withPublishServiceMixin(publishService): { 'nginx-ingress'+: { controller+: { publishService+: publishService } } },
      // Default: `2`
      withReplicaCount(replicaCount): { 'nginx-ingress'+: { controller+: { replicaCount: replicaCount } } },
      withResources(resources): { 'nginx-ingress'+: { controller+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { 'nginx-ingress'+: { controller+: { resources+: resources } } },
      withScope(scope): { 'nginx-ingress'+: { controller+: { scope: scope } } },
      // **Note:** This function merges passed data with existing values
      withScopeMixin(scope): { 'nginx-ingress'+: { controller+: { scope+: scope } } },
      withService(service): { 'nginx-ingress'+: { controller+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { 'nginx-ingress'+: { controller+: { service+: service } } },
    },
    defaultBackend: {
      podSecurityContext: {
        seccompProfile: {
          // Default: `"RuntimeDefault"`
          withType(type): { 'nginx-ingress'+: { defaultBackend+: { podSecurityContext+: { seccompProfile+: { type: type } } } } },
        },
        withSeccompProfile(seccompProfile): { 'nginx-ingress'+: { defaultBackend+: { podSecurityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { 'nginx-ingress'+: { defaultBackend+: { podSecurityContext+: { seccompProfile+: seccompProfile } } } },
      },
      resources: {
        requests: {
          // Default: `"5m"`
          withCpu(cpu): { 'nginx-ingress'+: { defaultBackend+: { resources+: { requests+: { cpu: cpu } } } } },
          // Default: `"5Mi"`
          withMemory(memory): { 'nginx-ingress'+: { defaultBackend+: { resources+: { requests+: { memory: memory } } } } },
        },
        withRequests(requests): { 'nginx-ingress'+: { defaultBackend+: { resources+: { requests: requests } } } },
        // **Note:** This function merges passed data with existing values
        withRequestsMixin(requests): { 'nginx-ingress'+: { defaultBackend+: { resources+: { requests+: requests } } } },
      },
      withPodSecurityContext(podSecurityContext): { 'nginx-ingress'+: { defaultBackend+: { podSecurityContext: podSecurityContext } } },
      // **Note:** This function merges passed data with existing values
      withPodSecurityContextMixin(podSecurityContext): { 'nginx-ingress'+: { defaultBackend+: { podSecurityContext+: podSecurityContext } } },
      withResources(resources): { 'nginx-ingress'+: { defaultBackend+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { 'nginx-ingress'+: { defaultBackend+: { resources+: resources } } },
    },
    rbac: {
      // Default: `true`
      withCreate(create): { 'nginx-ingress'+: { rbac+: { create: create } } },
      // Needed for k8s 1.20 and 1.21 https://github.com/kubernetes/ingress-nginx/issues/7510 https://github.com/kubernetes/ingress-nginx/issues/7519
      //
      // Default: `false`
      withScope(scope): { 'nginx-ingress'+: { rbac+: { scope: scope } } },
    },
    serviceAccount: {
      // Default: `true`
      withCreate(create): { 'nginx-ingress'+: { serviceAccount+: { create: create } } },
    },
    withController(controller): { 'nginx-ingress'+: { controller: controller } },
    // **Note:** This function merges passed data with existing values
    withControllerMixin(controller): { 'nginx-ingress'+: { controller+: controller } },
    withDefaultBackend(defaultBackend): { 'nginx-ingress'+: { defaultBackend: defaultBackend } },
    // **Note:** This function merges passed data with existing values
    withDefaultBackendMixin(defaultBackend): { 'nginx-ingress'+: { defaultBackend+: defaultBackend } },
    // Default: `false`
    withEnabled(enabled): { 'nginx-ingress'+: { enabled: enabled } },
    withRbac(rbac): { 'nginx-ingress'+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { 'nginx-ingress'+: { rbac+: rbac } },
    withServiceAccount(serviceAccount): { 'nginx-ingress'+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { 'nginx-ingress'+: { serviceAccount+: serviceAccount } },
    // Default: `"true"`
    withTcpExternalConfig(tcpExternalConfig): { 'nginx-ingress'+: { tcpExternalConfig: tcpExternalConfig } },
  },
  // Ingress controller to handle requests forwarded from other Geo sites. Configuration differences compared to the main nginx ingress:
  nginxIngressGeo: {
    controller: {
      addHeaders: {
        // Default: `"strict-origin-when-cross-origin"`
        withReferrerPolicy(referrerPolicy): { 'nginx-ingress-geo'+: { controller+: { addHeaders+: { 'Referrer-Policy': referrerPolicy } } } },
      },
      admissionWebhooks: {
        // Default: `false`
        withEnabled(enabled): { 'nginx-ingress-geo'+: { controller+: { admissionWebhooks+: { enabled: enabled } } } },
      },
      config: {
        // Default: `"load_module,lua_package,_by_lua,location,root,proxy_pass,serviceaccount,{,},',\""`
        withAnnotationValueWordBlocklist(annotationValueWordBlocklist): { 'nginx-ingress-geo'+: { controller+: { config+: { 'annotation-value-word-blocklist': annotationValueWordBlocklist } } } },
        // Default: `"true"`
        withHsts(hsts): { 'nginx-ingress-geo'+: { controller+: { config+: { hsts: hsts } } } },
        // Default: `"false"`
        withHstsIncludeSubdomains(hstsIncludeSubdomains): { 'nginx-ingress-geo'+: { controller+: { config+: { 'hsts-include-subdomains': hstsIncludeSubdomains } } } },
        // Default: `"63072000"`
        withHstsMaxAge(hstsMaxAge): { 'nginx-ingress-geo'+: { controller+: { config+: { 'hsts-max-age': hstsMaxAge } } } },
        // Default: `"256"`
        withServerNameHashBucketSize(serverNameHashBucketSize): { 'nginx-ingress-geo'+: { controller+: { config+: { 'server-name-hash-bucket-size': serverNameHashBucketSize } } } },
        // Default: `"false"`
        withServerTokens(serverTokens): { 'nginx-ingress-geo'+: { controller+: { config+: { 'server-tokens': serverTokens } } } },
        // Default: `"ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECD...`
        withSslCiphers(sslCiphers): { 'nginx-ingress-geo'+: { controller+: { config+: { 'ssl-ciphers': sslCiphers } } } },
        // Default: `"TLSv1.3 TLSv1.2"`
        withSslProtocols(sslProtocols): { 'nginx-ingress-geo'+: { controller+: { config+: { 'ssl-protocols': sslProtocols } } } },
        // Configure smaller defaults for upstream-keepalive-*, see https://kubernetes.github.io/ingress-nginx/user-guide/nginx-configuration
        //
        // Default: `100`
        withUpstreamKeepaliveConnections(upstreamKeepaliveConnections): { 'nginx-ingress-geo'+: { controller+: { config+: { 'upstream-keepalive-connections': upstreamKeepaliveConnections } } } },
        // 1000 requests per connection, before recycling
        //
        // Default: `1000`
        withUpstreamKeepaliveRequests(upstreamKeepaliveRequests): { 'nginx-ingress-geo'+: { controller+: { config+: { 'upstream-keepalive-requests': upstreamKeepaliveRequests } } } },
        // 30 second limit for connection reuse
        //
        // Default: `"30s"`
        withUpstreamKeepaliveTime(upstreamKeepaliveTime): { 'nginx-ingress-geo'+: { controller+: { config+: { 'upstream-keepalive-time': upstreamKeepaliveTime } } } },
        // 5 second timeout to hold open idle connections
        //
        // Default: `5`
        withUpstreamKeepaliveTimeout(upstreamKeepaliveTimeout): { 'nginx-ingress-geo'+: { controller+: { config+: { 'upstream-keepalive-timeout': upstreamKeepaliveTimeout } } } },
        // Pass incoming X-Forwarded-* headers to upstream. Required to handle requests from other Geo sites. https://kubernetes.github.io/ingress-nginx/user-guide/nginx-configuration/configmap/#use-forwarded-headers
        //
        // Default: `true`
        withUseForwardedHeaders(useForwardedHeaders): { 'nginx-ingress-geo'+: { controller+: { config+: { 'use-forwarded-headers': useForwardedHeaders } } } },
        // Default: `"true"`
        withUseHttp2(useHttp2): { 'nginx-ingress-geo'+: { controller+: { config+: { 'use-http2': useHttp2 } } } },
      },
      image: {
        // Default: `"sha256:11b2c6a89d8f47965d93f055d80bb101c9b7a77e74378f33397437cb72acb7a9"`
        withDigest(digest): { 'nginx-ingress-geo'+: { controller+: { image+: { digest: digest } } } },
        // Default: `"gitlab-org/cloud-native/charts/gitlab-ingress-nginx/controller"`
        withImage(image): { 'nginx-ingress-geo'+: { controller+: { image+: { image: image } } } },
        // Default: `"registry.gitlab.com"`
        withRegistry(registry): { 'nginx-ingress-geo'+: { controller+: { image+: { registry: registry } } } },
        // Default: `"v1.15.20-gitlab.0"`
        withTag(tag): { 'nginx-ingress-geo'+: { controller+: { image+: { tag: tag } } } },
      },
      ingressClassResource: {
        // Default: `"k8s.io/nginx-ingress-geo"`
        withControllerValue(controllerValue): { 'nginx-ingress-geo'+: { controller+: { ingressClassResource+: { controllerValue: controllerValue } } } },
        // Default: `"{{ include \"gitlab.geo.ingress.class.name\" $ | quote }}"`
        withName(name): { 'nginx-ingress-geo'+: { controller+: { ingressClassResource+: { name: name } } } },
      },
      metrics: {
        service: {
          annotations: {
            // Default: `"10254"`
            withGitlabComPrometheusPort(gitlabComPrometheusPort): { 'nginx-ingress-geo'+: { controller+: { metrics+: { service+: { annotations+: { 'gitlab.com/prometheus_port': gitlabComPrometheusPort } } } } } },
            // Default: `"true"`
            withGitlabComPrometheusScrape(gitlabComPrometheusScrape): { 'nginx-ingress-geo'+: { controller+: { metrics+: { service+: { annotations+: { 'gitlab.com/prometheus_scrape': gitlabComPrometheusScrape } } } } } },
            // Default: `"10254"`
            withPrometheusIoPort(prometheusIoPort): { 'nginx-ingress-geo'+: { controller+: { metrics+: { service+: { annotations+: { 'prometheus.io/port': prometheusIoPort } } } } } },
            // Default: `"true"`
            withPrometheusIoScrape(prometheusIoScrape): { 'nginx-ingress-geo'+: { controller+: { metrics+: { service+: { annotations+: { 'prometheus.io/scrape': prometheusIoScrape } } } } } },
          },
          withAnnotations(annotations): { 'nginx-ingress-geo'+: { controller+: { metrics+: { service+: { annotations: annotations } } } } },
          // **Note:** This function merges passed data with existing values
          withAnnotationsMixin(annotations): { 'nginx-ingress-geo'+: { controller+: { metrics+: { service+: { annotations+: annotations } } } } },
        },
        // Default: `true`
        withEnabled(enabled): { 'nginx-ingress-geo'+: { controller+: { metrics+: { enabled: enabled } } } },
        withService(service): { 'nginx-ingress-geo'+: { controller+: { metrics+: { service: service } } } },
        // **Note:** This function merges passed data with existing values
        withServiceMixin(service): { 'nginx-ingress-geo'+: { controller+: { metrics+: { service+: service } } } },
      },
      podSecurityContext: {
        seccompProfile: {
          // Default: `"RuntimeDefault"`
          withType(type): { 'nginx-ingress-geo'+: { controller+: { podSecurityContext+: { seccompProfile+: { type: type } } } } },
        },
        withSeccompProfile(seccompProfile): { 'nginx-ingress-geo'+: { controller+: { podSecurityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { 'nginx-ingress-geo'+: { controller+: { podSecurityContext+: { seccompProfile+: seccompProfile } } } },
      },
      publishService: {
        // Default: `true`
        withEnabled(enabled): { 'nginx-ingress-geo'+: { controller+: { publishService+: { enabled: enabled } } } },
      },
      resources: {
        requests: {
          // Default: `"100m"`
          withCpu(cpu): { 'nginx-ingress-geo'+: { controller+: { resources+: { requests+: { cpu: cpu } } } } },
          // Default: `"100Mi"`
          withMemory(memory): { 'nginx-ingress-geo'+: { controller+: { resources+: { requests+: { memory: memory } } } } },
        },
        withRequests(requests): { 'nginx-ingress-geo'+: { controller+: { resources+: { requests: requests } } } },
        // **Note:** This function merges passed data with existing values
        withRequestsMixin(requests): { 'nginx-ingress-geo'+: { controller+: { resources+: { requests+: requests } } } },
      },
      scope: {
        // Default: `true`
        withEnabled(enabled): { 'nginx-ingress-geo'+: { controller+: { scope+: { enabled: enabled } } } },
      },
      service: {
        internal: {
          // Default: `false`
          withAppProtocol(appProtocol): { 'nginx-ingress-geo'+: { controller+: { service+: { internal+: { appProtocol: appProtocol } } } } },
        },
        // Transforms each element using the function f.
        mapIpFamilies(f): { 'nginx-ingress-geo'+: { controller+: { service+: { ipFamilies: std.map(f, super.ipFamilies) } } } },
        // Default: `false`
        withAppProtocol(appProtocol): { 'nginx-ingress-geo'+: { controller+: { service+: { appProtocol: appProtocol } } } },
        // Default: `"Local"`
        withExternalTrafficPolicy(externalTrafficPolicy): { 'nginx-ingress-geo'+: { controller+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } } },
        withInternal(internal): { 'nginx-ingress-geo'+: { controller+: { service+: { internal: internal } } } },
        // **Note:** This function merges passed data with existing values
        withInternalMixin(internal): { 'nginx-ingress-geo'+: { controller+: { service+: { internal+: internal } } } },
        // Configure no IP families to delegate assignment to controller based on cluster config.
        withIpFamilies(ipFamilies): { 'nginx-ingress-geo'+: { controller+: { service+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } } },
        // Configure no IP families to delegate assignment to controller based on cluster config.
        //
        // **Note:** This function appends passed data to existing values
        withIpFamiliesMixin(ipFamilies): { 'nginx-ingress-geo'+: { controller+: { service+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } } },
        // Default: `"PreferDualStack"`
        withIpFamilyPolicy(ipFamilyPolicy): { 'nginx-ingress-geo'+: { controller+: { service+: { ipFamilyPolicy: ipFamilyPolicy } } } },
      },
      withAddHeaders(addHeaders): { 'nginx-ingress-geo'+: { controller+: { addHeaders: addHeaders } } },
      // **Note:** This function merges passed data with existing values
      withAddHeadersMixin(addHeaders): { 'nginx-ingress-geo'+: { controller+: { addHeaders+: addHeaders } } },
      withAdmissionWebhooks(admissionWebhooks): { 'nginx-ingress-geo'+: { controller+: { admissionWebhooks: admissionWebhooks } } },
      // **Note:** This function merges passed data with existing values
      withAdmissionWebhooksMixin(admissionWebhooks): { 'nginx-ingress-geo'+: { controller+: { admissionWebhooks+: admissionWebhooks } } },
      withConfig(config): { 'nginx-ingress-geo'+: { controller+: { config: config } } },
      // **Note:** This function merges passed data with existing values
      withConfigMixin(config): { 'nginx-ingress-geo'+: { controller+: { config+: config } } },
      // Default: `"ingress-controller-leader-geo"`
      withElectionID(electionID): { 'nginx-ingress-geo'+: { controller+: { electionID: electionID } } },
      withImage(image): { 'nginx-ingress-geo'+: { controller+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { 'nginx-ingress-geo'+: { controller+: { image+: image } } },
      // Default: `false`
      withIngressClassByName(ingressClassByName): { 'nginx-ingress-geo'+: { controller+: { ingressClassByName: ingressClassByName } } },
      withIngressClassResource(ingressClassResource): { 'nginx-ingress-geo'+: { controller+: { ingressClassResource: ingressClassResource } } },
      // **Note:** This function merges passed data with existing values
      withIngressClassResourceMixin(ingressClassResource): { 'nginx-ingress-geo'+: { controller+: { ingressClassResource+: ingressClassResource } } },
      withMetrics(metrics): { 'nginx-ingress-geo'+: { controller+: { metrics: metrics } } },
      // **Note:** This function merges passed data with existing values
      withMetricsMixin(metrics): { 'nginx-ingress-geo'+: { controller+: { metrics+: metrics } } },
      // Default: `1`
      withMinAvailable(minAvailable): { 'nginx-ingress-geo'+: { controller+: { minAvailable: minAvailable } } },
      withPodSecurityContext(podSecurityContext): { 'nginx-ingress-geo'+: { controller+: { podSecurityContext: podSecurityContext } } },
      // **Note:** This function merges passed data with existing values
      withPodSecurityContextMixin(podSecurityContext): { 'nginx-ingress-geo'+: { controller+: { podSecurityContext+: podSecurityContext } } },
      withPublishService(publishService): { 'nginx-ingress-geo'+: { controller+: { publishService: publishService } } },
      // **Note:** This function merges passed data with existing values
      withPublishServiceMixin(publishService): { 'nginx-ingress-geo'+: { controller+: { publishService+: publishService } } },
      // Default: `2`
      withReplicaCount(replicaCount): { 'nginx-ingress-geo'+: { controller+: { replicaCount: replicaCount } } },
      withResources(resources): { 'nginx-ingress-geo'+: { controller+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { 'nginx-ingress-geo'+: { controller+: { resources+: resources } } },
      withScope(scope): { 'nginx-ingress-geo'+: { controller+: { scope: scope } } },
      // **Note:** This function merges passed data with existing values
      withScopeMixin(scope): { 'nginx-ingress-geo'+: { controller+: { scope+: scope } } },
      withService(service): { 'nginx-ingress-geo'+: { controller+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { 'nginx-ingress-geo'+: { controller+: { service+: service } } },
    },
    defaultBackend: {
      podSecurityContext: {
        seccompProfile: {
          // Default: `"RuntimeDefault"`
          withType(type): { 'nginx-ingress-geo'+: { defaultBackend+: { podSecurityContext+: { seccompProfile+: { type: type } } } } },
        },
        withSeccompProfile(seccompProfile): { 'nginx-ingress-geo'+: { defaultBackend+: { podSecurityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { 'nginx-ingress-geo'+: { defaultBackend+: { podSecurityContext+: { seccompProfile+: seccompProfile } } } },
      },
      resources: {
        requests: {
          // Default: `"5m"`
          withCpu(cpu): { 'nginx-ingress-geo'+: { defaultBackend+: { resources+: { requests+: { cpu: cpu } } } } },
          // Default: `"5Mi"`
          withMemory(memory): { 'nginx-ingress-geo'+: { defaultBackend+: { resources+: { requests+: { memory: memory } } } } },
        },
        withRequests(requests): { 'nginx-ingress-geo'+: { defaultBackend+: { resources+: { requests: requests } } } },
        // **Note:** This function merges passed data with existing values
        withRequestsMixin(requests): { 'nginx-ingress-geo'+: { defaultBackend+: { resources+: { requests+: requests } } } },
      },
      withPodSecurityContext(podSecurityContext): { 'nginx-ingress-geo'+: { defaultBackend+: { podSecurityContext: podSecurityContext } } },
      // **Note:** This function merges passed data with existing values
      withPodSecurityContextMixin(podSecurityContext): { 'nginx-ingress-geo'+: { defaultBackend+: { podSecurityContext+: podSecurityContext } } },
      withResources(resources): { 'nginx-ingress-geo'+: { defaultBackend+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { 'nginx-ingress-geo'+: { defaultBackend+: { resources+: resources } } },
    },
    rbac: {
      // Default: `true`
      withCreate(create): { 'nginx-ingress-geo'+: { rbac+: { create: create } } },
      // Needed for k8s 1.20 and 1.21 https://github.com/kubernetes/ingress-nginx/issues/7510 https://github.com/kubernetes/ingress-nginx/issues/7519
      //
      // Default: `false`
      withScope(scope): { 'nginx-ingress-geo'+: { rbac+: { scope: scope } } },
    },
    serviceAccount: {
      // Default: `true`
      withCreate(create): { 'nginx-ingress-geo'+: { serviceAccount+: { create: create } } },
    },
    withController(controller): { 'nginx-ingress-geo'+: { controller: controller } },
    // **Note:** This function merges passed data with existing values
    withControllerMixin(controller): { 'nginx-ingress-geo'+: { controller+: controller } },
    withDefaultBackend(defaultBackend): { 'nginx-ingress-geo'+: { defaultBackend: defaultBackend } },
    // **Note:** This function merges passed data with existing values
    withDefaultBackendMixin(defaultBackend): { 'nginx-ingress-geo'+: { defaultBackend+: defaultBackend } },
    // Default: `false`
    withEnabled(enabled): { 'nginx-ingress-geo'+: { enabled: enabled } },
    // A pre-defined/static external IP can be configured with global.hosts.externalGeoIP.
    //
    // Default: `"{{ .Values.global.hosts.externalGeoIP }}"`
    withExternalIpTpl(externalIpTpl): { 'nginx-ingress-geo'+: { externalIpTpl: externalIpTpl } },
    withRbac(rbac): { 'nginx-ingress-geo'+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { 'nginx-ingress-geo'+: { rbac+: rbac } },
    withServiceAccount(serviceAccount): { 'nginx-ingress-geo'+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { 'nginx-ingress-geo'+: { serviceAccount+: serviceAccount } },
    // Default: `"true"`
    withTcpExternalConfig(tcpExternalConfig): { 'nginx-ingress-geo'+: { tcpExternalConfig: tcpExternalConfig } },
  },
  // Installation & configuration of OpenBao
  openbao: {
    config: {
      audit: {
        http: {
          // Default: `true`
          withEnabled(enabled): { openbao+: { config+: { audit+: { http+: { enabled: enabled } } } } },
          // Go-duration string (e.g. "5s") for the audit http device request_timeout. Empty (default) emits no request_timeout. Setting or unsetting it on a running install swaps the audit device path so the change is a remove+add, not an in-place modify (see the openbao subchart values.yaml).
          //
          // Default: `""`
          withRequestTimeout(requestTimeout): { openbao+: { config+: { audit+: { http+: { requestTimeout: requestTimeout } } } } },
          // Default: `"{{ include \"gitlab.workhorse.url\" . }}/api/v4/internal/secrets_manager/audit_logs"`
          withStreamingUri(streamingUri): { openbao+: { config+: { audit+: { http+: { streamingUri: streamingUri } } } } },
        },
        withHttp(http): { openbao+: { config+: { audit+: { http: http } } } },
        // **Note:** This function merges passed data with existing values
        withHttpMixin(http): { openbao+: { config+: { audit+: { http+: http } } } },
      },
      // Use external hostname in OpenBao auth.
      initialize: {
        // Default: `"{{ include \"gitlab.gitlab.url\" . }}"`
        withBoundIssuer(boundIssuer): { openbao+: { config+: { initialize+: { boundIssuer: boundIssuer } } } },
        // Default: `"{{ include \"gitlab.gitlab.url\" . }}"`
        withOidcDiscoveryUrl(oidcDiscoveryUrl): { openbao+: { config+: { initialize+: { oidcDiscoveryUrl: oidcDiscoveryUrl } } } },
      },
      storage: {
        postgresql: {
          connection: {
            // Empty allows global.openbao.psql.database. Set explicitly to override.
            //
            // Default: `""`
            withDatabase(database): { openbao+: { config+: { storage+: { postgresql+: { connection+: { database: database } } } } } },
            // Default: `""`
            withHost(host): { openbao+: { config+: { storage+: { postgresql+: { connection+: { host: host } } } } } },
            // One of disable, allow, prefer, require, verify-ca, verify-full. null allows global.openbao.psql.sslMode, then global.psql.sslMode; with neither set no sslmode is emitted and pgx defaults to prefer.
            withSslMode(sslMode): { openbao+: { config+: { storage+: { postgresql+: { connection+: { sslMode: sslMode } } } } } },
            // Empty allows global.openbao.psql.username. Set explicitly to override.
            //
            // Default: `""`
            withUsername(username): { openbao+: { config+: { storage+: { postgresql+: { connection+: { username: username } } } } } },
          },
          withConnection(connection): { openbao+: { config+: { storage+: { postgresql+: { connection: connection } } } } },
          // **Note:** This function merges passed data with existing values
          withConnectionMixin(connection): { openbao+: { config+: { storage+: { postgresql+: { connection+: connection } } } } },
        },
        withPostgresql(postgresql): { openbao+: { config+: { storage+: { postgresql: postgresql } } } },
        // **Note:** This function merges passed data with existing values
        withPostgresqlMixin(postgresql): { openbao+: { config+: { storage+: { postgresql+: postgresql } } } },
      },
      unseal: {
        static: {
          // Default: `"/srv/openbao/keys/gl-unseal-1"`
          withCurrentKey(currentKey): { openbao+: { config+: { unseal+: { static+: { currentKey: currentKey } } } } },
          // Default: `"gl-unseal-1"`
          withCurrentKeyId(currentKeyId): { openbao+: { config+: { unseal+: { static+: { currentKeyId: currentKeyId } } } } },
          // Default: `true`
          withEnabled(enabled): { openbao+: { config+: { unseal+: { static+: { enabled: enabled } } } } },
          // Default: `""`
          withPreviousKey(previousKey): { openbao+: { config+: { unseal+: { static+: { previousKey: previousKey } } } } },
          // Set both to enable unseal key rotation. previousKeyId/previousKey are the outgoing (old) key's existing id and mount path. The new currentKeyId must be a fresh, never-reused id. Set global.openbao.unseal.previousKeyField to the secret field the old key is already in. https://docs.gitlab.com/charts/charts/openbao/#rotate-the-static-unseal-key
          //
          // Default: `""`
          withPreviousKeyId(previousKeyId): { openbao+: { config+: { unseal+: { static+: { previousKeyId: previousKeyId } } } } },
        },
        withStatic(static): { openbao+: { config+: { unseal+: { static: static } } } },
        // **Note:** This function merges passed data with existing values
        withStaticMixin(static): { openbao+: { config+: { unseal+: { static+: static } } } },
      },
      withAudit(audit): { openbao+: { config+: { audit: audit } } },
      // **Note:** This function merges passed data with existing values
      withAuditMixin(audit): { openbao+: { config+: { audit+: audit } } },
      // Use external hostname in OpenBao auth.
      withInitialize(initialize): { openbao+: { config+: { initialize: initialize } } },
      // Use external hostname in OpenBao auth.
      //
      // **Note:** This function merges passed data with existing values
      withInitializeMixin(initialize): { openbao+: { config+: { initialize+: initialize } } },
      withStorage(storage): { openbao+: { config+: { storage: storage } } },
      // **Note:** This function merges passed data with existing values
      withStorageMixin(storage): { openbao+: { config+: { storage+: storage } } },
      withUnseal(unseal): { openbao+: { config+: { unseal: unseal } } },
      // **Note:** This function merges passed data with existing values
      withUnsealMixin(unseal): { openbao+: { config+: { unseal+: unseal } } },
    },
    httpAuditSecret: {
      // Default: `false`
      withGenerate(generate): { openbao+: { httpAuditSecret+: { generate: generate } } },
    },
    // Disable Openbao managed unseal and audting secret and mount secret managed by shared secrets.
    staticUnsealSecret: {
      // Default: `false`
      withGenerate(generate): { openbao+: { staticUnsealSecret+: { generate: generate } } },
    },
    withConfig(config): { openbao+: { config: config } },
    // **Note:** This function merges passed data with existing values
    withConfigMixin(config): { openbao+: { config+: config } },
    // Default: `"{{- if .Values.config.unseal.static.enabled }}\n- name: unseal\n  mountPath: {{ .Values.config.unseal.static.currentKey...`
    withExtraVolumeMounts(extraVolumeMounts): { openbao+: { extraVolumeMounts: extraVolumeMounts } },
    // Default: `"{{- if .Values.config.unseal.static.enabled }}\n- name: unseal\n  secret:\n    secretName: '{{ template \"gitlab.openba...`
    withExtraVolumes(extraVolumes): { openbao+: { extraVolumes: extraVolumes } },
    withHttpAuditSecret(httpAuditSecret): { openbao+: { httpAuditSecret: httpAuditSecret } },
    // **Note:** This function merges passed data with existing values
    withHttpAuditSecretMixin(httpAuditSecret): { openbao+: { httpAuditSecret+: httpAuditSecret } },
    // Default: `false`
    withInstall(install): { openbao+: { install: install } },
    // Disable Openbao managed unseal and audting secret and mount secret managed by shared secrets.
    withStaticUnsealSecret(staticUnsealSecret): { openbao+: { staticUnsealSecret: staticUnsealSecret } },
    // Disable Openbao managed unseal and audting secret and mount secret managed by shared secrets.
    //
    // **Note:** This function merges passed data with existing values
    withStaticUnsealSecretMixin(staticUnsealSecret): { openbao+: { staticUnsealSecret+: staticUnsealSecret } },
    withWorkhorse(workhorse): { openbao+: { workhorse: workhorse } },
    // **Note:** This function merges passed data with existing values
    withWorkhorseMixin(workhorse): { openbao+: { workhorse+: workhorse } },
  },
  // Installation & configuration of stable/prometheus See dependencies in Chart.yaml for current version
  prometheus: {
    alertmanager: {
      // Default: `false`
      withEnabled(enabled): { prometheus+: { alertmanager+: { enabled: enabled } } },
    },
    configmapReload: {
      prometheus: {
        containerSecurityContext: {
          capabilities: {
            // Transforms each element using the function f.
            mapDrop(f): { prometheus+: { configmapReload+: { prometheus+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } } },
            withDrop(drop): { prometheus+: { configmapReload+: { prometheus+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } } },
            // **Note:** This function appends passed data to existing values
            withDropMixin(drop): { prometheus+: { configmapReload+: { prometheus+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } } },
          },
          seccompProfile: {
            // Default: `"RuntimeDefault"`
            withType(type): { prometheus+: { configmapReload+: { prometheus+: { containerSecurityContext+: { seccompProfile+: { type: type } } } } } },
          },
          // Default: `false`
          withAllowPrivilegeEscalation(allowPrivilegeEscalation): { prometheus+: { configmapReload+: { prometheus+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } } },
          withCapabilities(capabilities): { prometheus+: { configmapReload+: { prometheus+: { containerSecurityContext+: { capabilities: capabilities } } } } },
          // **Note:** This function merges passed data with existing values
          withCapabilitiesMixin(capabilities): { prometheus+: { configmapReload+: { prometheus+: { containerSecurityContext+: { capabilities+: capabilities } } } } },
          // Default: `true`
          withRunAsNonRoot(runAsNonRoot): { prometheus+: { configmapReload+: { prometheus+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } } } },
          // Default: `1000`
          withRunAsUser(runAsUser): { prometheus+: { configmapReload+: { prometheus+: { containerSecurityContext+: { runAsUser: runAsUser } } } } },
          withSeccompProfile(seccompProfile): { prometheus+: { configmapReload+: { prometheus+: { containerSecurityContext+: { seccompProfile: seccompProfile } } } } },
          // **Note:** This function merges passed data with existing values
          withSeccompProfileMixin(seccompProfile): { prometheus+: { configmapReload+: { prometheus+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } } } },
        },
        withContainerSecurityContext(containerSecurityContext): { prometheus+: { configmapReload+: { prometheus+: { containerSecurityContext: containerSecurityContext } } } },
        // **Note:** This function merges passed data with existing values
        withContainerSecurityContextMixin(containerSecurityContext): { prometheus+: { configmapReload+: { prometheus+: { containerSecurityContext+: containerSecurityContext } } } },
      },
      withPrometheus(prometheus): { prometheus+: { configmapReload+: { prometheus: prometheus } } },
      // **Note:** This function merges passed data with existing values
      withPrometheusMixin(prometheus): { prometheus+: { configmapReload+: { prometheus+: prometheus } } },
    },
    kubeStateMetrics: {
      // Default: `false`
      withEnabled(enabled): { prometheus+: { 'kube-state-metrics'+: { enabled: enabled } } },
    },
    podSecurityPolicy: {
      // Default: `false`
      withEnabled(enabled): { prometheus+: { podSecurityPolicy+: { enabled: enabled } } },
    },
    prometheusNodeExporter: {
      // Default: `false`
      withEnabled(enabled): { prometheus+: { 'prometheus-node-exporter'+: { enabled: enabled } } },
    },
    prometheusPushgateway: {
      // Default: `false`
      withEnabled(enabled): { prometheus+: { 'prometheus-pushgateway'+: { enabled: enabled } } },
    },
    rbac: {
      // Default: `true`
      withCreate(create): { prometheus+: { rbac+: { create: create } } },
    },
    // Disable the default scrape jobs of the Prometheus chart. GitLab supplies its own jobs in `serverFiles."prometheus.yml".scrape_configs` below. Two sources of jobs make duplicate job names, and Prometheus does not start. Issue #6413 tracks the move of the GitLab jobs to this structure.
    scrapeConfigs: {
      kubernetesApiServers: {
        // Default: `false`
        withEnabled(enabled): { prometheus+: { scrapeConfigs+: { 'kubernetes-api-servers'+: { enabled: enabled } } } },
      },
      kubernetesNodes: {
        // Default: `false`
        withEnabled(enabled): { prometheus+: { scrapeConfigs+: { 'kubernetes-nodes'+: { enabled: enabled } } } },
      },
      kubernetesNodesCadvisor: {
        // Default: `false`
        withEnabled(enabled): { prometheus+: { scrapeConfigs+: { 'kubernetes-nodes-cadvisor'+: { enabled: enabled } } } },
      },
      kubernetesPods: {
        // Default: `false`
        withEnabled(enabled): { prometheus+: { scrapeConfigs+: { 'kubernetes-pods'+: { enabled: enabled } } } },
      },
      kubernetesPodsSlow: {
        // Default: `false`
        withEnabled(enabled): { prometheus+: { scrapeConfigs+: { 'kubernetes-pods-slow'+: { enabled: enabled } } } },
      },
      kubernetesServiceEndpoints: {
        // Default: `false`
        withEnabled(enabled): { prometheus+: { scrapeConfigs+: { 'kubernetes-service-endpoints'+: { enabled: enabled } } } },
      },
      kubernetesServiceEndpointsSlow: {
        // Default: `false`
        withEnabled(enabled): { prometheus+: { scrapeConfigs+: { 'kubernetes-service-endpoints-slow'+: { enabled: enabled } } } },
      },
      kubernetesServices: {
        // Default: `false`
        withEnabled(enabled): { prometheus+: { scrapeConfigs+: { 'kubernetes-services'+: { enabled: enabled } } } },
      },
      prometheus: {
        // Default: `false`
        withEnabled(enabled): { prometheus+: { scrapeConfigs+: { prometheus+: { enabled: enabled } } } },
      },
      prometheusPushgateway: {
        // Default: `false`
        withEnabled(enabled): { prometheus+: { scrapeConfigs+: { 'prometheus-pushgateway'+: { enabled: enabled } } } },
      },
      withKubernetesApiServers(kubernetesApiServers): { prometheus+: { scrapeConfigs+: { 'kubernetes-api-servers': kubernetesApiServers } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesApiServersMixin(kubernetesApiServers): { prometheus+: { scrapeConfigs+: { 'kubernetes-api-servers'+: kubernetesApiServers } } },
      withKubernetesNodes(kubernetesNodes): { prometheus+: { scrapeConfigs+: { 'kubernetes-nodes': kubernetesNodes } } },
      withKubernetesNodesCadvisor(kubernetesNodesCadvisor): { prometheus+: { scrapeConfigs+: { 'kubernetes-nodes-cadvisor': kubernetesNodesCadvisor } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesNodesCadvisorMixin(kubernetesNodesCadvisor): { prometheus+: { scrapeConfigs+: { 'kubernetes-nodes-cadvisor'+: kubernetesNodesCadvisor } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesNodesMixin(kubernetesNodes): { prometheus+: { scrapeConfigs+: { 'kubernetes-nodes'+: kubernetesNodes } } },
      withKubernetesPods(kubernetesPods): { prometheus+: { scrapeConfigs+: { 'kubernetes-pods': kubernetesPods } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesPodsMixin(kubernetesPods): { prometheus+: { scrapeConfigs+: { 'kubernetes-pods'+: kubernetesPods } } },
      withKubernetesPodsSlow(kubernetesPodsSlow): { prometheus+: { scrapeConfigs+: { 'kubernetes-pods-slow': kubernetesPodsSlow } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesPodsSlowMixin(kubernetesPodsSlow): { prometheus+: { scrapeConfigs+: { 'kubernetes-pods-slow'+: kubernetesPodsSlow } } },
      withKubernetesServiceEndpoints(kubernetesServiceEndpoints): { prometheus+: { scrapeConfigs+: { 'kubernetes-service-endpoints': kubernetesServiceEndpoints } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesServiceEndpointsMixin(kubernetesServiceEndpoints): { prometheus+: { scrapeConfigs+: { 'kubernetes-service-endpoints'+: kubernetesServiceEndpoints } } },
      withKubernetesServiceEndpointsSlow(kubernetesServiceEndpointsSlow): { prometheus+: { scrapeConfigs+: { 'kubernetes-service-endpoints-slow': kubernetesServiceEndpointsSlow } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesServiceEndpointsSlowMixin(kubernetesServiceEndpointsSlow): { prometheus+: { scrapeConfigs+: { 'kubernetes-service-endpoints-slow'+: kubernetesServiceEndpointsSlow } } },
      withKubernetesServices(kubernetesServices): { prometheus+: { scrapeConfigs+: { 'kubernetes-services': kubernetesServices } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesServicesMixin(kubernetesServices): { prometheus+: { scrapeConfigs+: { 'kubernetes-services'+: kubernetesServices } } },
      withPrometheus(prometheus): { prometheus+: { scrapeConfigs+: { prometheus: prometheus } } },
      // **Note:** This function merges passed data with existing values
      withPrometheusMixin(prometheus): { prometheus+: { scrapeConfigs+: { prometheus+: prometheus } } },
      withPrometheusPushgateway(prometheusPushgateway): { prometheus+: { scrapeConfigs+: { 'prometheus-pushgateway': prometheusPushgateway } } },
      // **Note:** This function merges passed data with existing values
      withPrometheusPushgatewayMixin(prometheusPushgateway): { prometheus+: { scrapeConfigs+: { 'prometheus-pushgateway'+: prometheusPushgateway } } },
    },
    server: {
      containerSecurityContext: {
        capabilities: {
          // Transforms each element using the function f.
          mapDrop(f): { prometheus+: { server+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          withDrop(drop): { prometheus+: { server+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { prometheus+: { server+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        seccompProfile: {
          // Default: `"RuntimeDefault"`
          withType(type): { prometheus+: { server+: { containerSecurityContext+: { seccompProfile+: { type: type } } } } },
        },
        // Default: `false`
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { prometheus+: { server+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        withCapabilities(capabilities): { prometheus+: { server+: { containerSecurityContext+: { capabilities: capabilities } } } },
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { prometheus+: { server+: { containerSecurityContext+: { capabilities+: capabilities } } } },
        // Default: `true`
        withRunAsNonRoot(runAsNonRoot): { prometheus+: { server+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } } },
        // Default: `1000`
        withRunAsUser(runAsUser): { prometheus+: { server+: { containerSecurityContext+: { runAsUser: runAsUser } } } },
        withSeccompProfile(seccompProfile): { prometheus+: { server+: { containerSecurityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { prometheus+: { server+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } } },
      },
      // Keep the PVC, and the metrics on it, when the subchart is disabled or the release is uninstalled. Delete the PVC manually to reclaim the storage. Helm reads the annotation from the PVC in the cluster: upgrade the chart before you set `install: false`, or add the annotation to the PVC first.
      persistentVolume: {
        annotations: {
          // Default: `"keep"`
          withHelmShResourcePolicy(helmShResourcePolicy): { prometheus+: { server+: { persistentVolume+: { annotations+: { 'helm.sh/resource-policy': helmShResourcePolicy } } } } },
        },
        withAnnotations(annotations): { prometheus+: { server+: { persistentVolume+: { annotations: annotations } } } },
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { prometheus+: { server+: { persistentVolume+: { annotations+: annotations } } } },
      },
      strategy: {
        // Default: `"Recreate"`
        withType(type): { prometheus+: { server+: { strategy+: { type: type } } } },
      },
      withContainerSecurityContext(containerSecurityContext): { prometheus+: { server+: { containerSecurityContext: containerSecurityContext } } },
      // **Note:** This function merges passed data with existing values
      withContainerSecurityContextMixin(containerSecurityContext): { prometheus+: { server+: { containerSecurityContext+: containerSecurityContext } } },
      // Keep the PVC, and the metrics on it, when the subchart is disabled or the release is uninstalled. Delete the PVC manually to reclaim the storage. Helm reads the annotation from the PVC in the cluster: upgrade the chart before you set `install: false`, or add the annotation to the PVC first.
      withPersistentVolume(persistentVolume): { prometheus+: { server+: { persistentVolume: persistentVolume } } },
      // Keep the PVC, and the metrics on it, when the subchart is disabled or the release is uninstalled. Delete the PVC manually to reclaim the storage. Helm reads the annotation from the PVC in the cluster: upgrade the chart before you set `install: false`, or add the annotation to the PVC first.
      //
      // **Note:** This function merges passed data with existing values
      withPersistentVolumeMixin(persistentVolume): { prometheus+: { server+: { persistentVolume+: persistentVolume } } },
      // Default: `"15d"`
      withRetention(retention): { prometheus+: { server+: { retention: retention } } },
      withStrategy(strategy): { prometheus+: { server+: { strategy: strategy } } },
      // **Note:** This function merges passed data with existing values
      withStrategyMixin(strategy): { prometheus+: { server+: { strategy+: strategy } } },
    },
    serverFiles: {
      prometheusYml: {
        // Transforms each element using the function f.
        mapScrapeConfigs(f): { prometheus+: { serverFiles+: { 'prometheus.yml'+: { scrape_configs: std.map(f, super.scrape_configs) } } } },
        // Helpers to construct a single item of `scrape_configs`.
        scrapeConfigs: {
          // Helpers to construct a single item of `kubernetes_sd_configs`.
          kubernetesSdConfigs: {
            withRole(role): { role: role },
          },
          // Transforms each element using the function f.
          mapKubernetesSdConfigs(f): { kubernetes_sd_configs: std.map(f, super.kubernetes_sd_configs) },
          // Transforms each element using the function f.
          mapRelabelConfigs(f): { relabel_configs: std.map(f, super.relabel_configs) },
          // Transforms each element using the function f.
          mapStaticConfigs(f): { static_configs: std.map(f, super.static_configs) },
          params: {
            // Transforms each element using the function f.
            mapModule(f): { params+: { module: std.map(f, super.module) } },
            withModule(module): { params+: { module: if std.isArray(v=module) then module else [module] } },
            // **Note:** This function appends passed data to existing values
            withModuleMixin(module): { params+: { module+: if std.isArray(v=module) then module else [module] } },
          },
          // Helpers to construct a single item of `relabel_configs`.
          relabelConfigs: {
            // Transforms each element using the function f.
            mapSourceLabels(f): { source_labels: std.map(f, super.source_labels) },
            withAction(action): { action: action },
            withRegex(regex): { regex: regex },
            withReplacement(replacement): { replacement: replacement },
            withSourceLabels(sourceLabels): { source_labels: if std.isArray(v=sourceLabels) then sourceLabels else [sourceLabels] },
            // **Note:** This function appends passed data to existing values
            withSourceLabelsMixin(sourceLabels): { source_labels+: if std.isArray(v=sourceLabels) then sourceLabels else [sourceLabels] },
            withTargetLabel(targetLabel): { target_label: targetLabel },
          },
          // Helpers to construct a single item of `static_configs`.
          staticConfigs: {
            // Transforms each element using the function f.
            mapTargets(f): { targets: std.map(f, super.targets) },
            withTargets(targets): { targets: if std.isArray(v=targets) then targets else [targets] },
            // **Note:** This function appends passed data to existing values
            withTargetsMixin(targets): { targets+: if std.isArray(v=targets) then targets else [targets] },
          },
          tlsConfig: {
            // Default: `"/var/run/secrets/kubernetes.io/serviceaccount/ca.crt"`
            withCaFile(caFile): { tls_config+: { ca_file: caFile } },
            // Default: `true`
            withInsecureSkipVerify(insecureSkipVerify): { tls_config+: { insecure_skip_verify: insecureSkipVerify } },
          },
          // Default: `"/var/run/secrets/kubernetes.io/serviceaccount/token"`
          withBearerTokenFile(bearerTokenFile): { bearer_token_file: bearerTokenFile },
          withJobName(jobName): { job_name: jobName },
          withKubernetesSdConfigs(kubernetesSdConfigs): { kubernetes_sd_configs: if std.isArray(v=kubernetesSdConfigs) then kubernetesSdConfigs else [kubernetesSdConfigs] },
          // **Note:** This function appends passed data to existing values
          withKubernetesSdConfigsMixin(kubernetesSdConfigs): { kubernetes_sd_configs+: if std.isArray(v=kubernetesSdConfigs) then kubernetesSdConfigs else [kubernetesSdConfigs] },
          // Default: `"/probe"`
          withMetricsPath(metricsPath): { metrics_path: metricsPath },
          withParams(params): { params: params },
          // **Note:** This function merges passed data with existing values
          withParamsMixin(params): { params+: params },
          withRelabelConfigs(relabelConfigs): { relabel_configs: if std.isArray(v=relabelConfigs) then relabelConfigs else [relabelConfigs] },
          // **Note:** This function appends passed data to existing values
          withRelabelConfigsMixin(relabelConfigs): { relabel_configs+: if std.isArray(v=relabelConfigs) then relabelConfigs else [relabelConfigs] },
          // Default: `"https"`
          withScheme(scheme): { scheme: scheme },
          withStaticConfigs(staticConfigs): { static_configs: if std.isArray(v=staticConfigs) then staticConfigs else [staticConfigs] },
          // **Note:** This function appends passed data to existing values
          withStaticConfigsMixin(staticConfigs): { static_configs+: if std.isArray(v=staticConfigs) then staticConfigs else [staticConfigs] },
          withTlsConfig(tlsConfig): { tls_config: tlsConfig },
          // **Note:** This function merges passed data with existing values
          withTlsConfigMixin(tlsConfig): { tls_config+: tlsConfig },
        },
        withScrapeConfigs(scrapeConfigs): { prometheus+: { serverFiles+: { 'prometheus.yml'+: { scrape_configs: if std.isArray(v=scrapeConfigs) then scrapeConfigs else [scrapeConfigs] } } } },
        // **Note:** This function appends passed data to existing values
        withScrapeConfigsMixin(scrapeConfigs): { prometheus+: { serverFiles+: { 'prometheus.yml'+: { scrape_configs+: if std.isArray(v=scrapeConfigs) then scrapeConfigs else [scrapeConfigs] } } } },
      },
      withPrometheusYml(prometheusYml): { prometheus+: { serverFiles+: { 'prometheus.yml': prometheusYml } } },
      // **Note:** This function merges passed data with existing values
      withPrometheusYmlMixin(prometheusYml): { prometheus+: { serverFiles+: { 'prometheus.yml'+: prometheusYml } } },
    },
    withAlertmanager(alertmanager): { prometheus+: { alertmanager: alertmanager } },
    // **Note:** This function merges passed data with existing values
    withAlertmanagerMixin(alertmanager): { prometheus+: { alertmanager+: alertmanager } },
    withConfigmapReload(configmapReload): { prometheus+: { configmapReload: configmapReload } },
    // **Note:** This function merges passed data with existing values
    withConfigmapReloadMixin(configmapReload): { prometheus+: { configmapReload+: configmapReload } },
    // Default: `true`
    withInstall(install): { prometheus+: { install: install } },
    withKubeStateMetrics(kubeStateMetrics): { prometheus+: { 'kube-state-metrics': kubeStateMetrics } },
    // **Note:** This function merges passed data with existing values
    withKubeStateMetricsMixin(kubeStateMetrics): { prometheus+: { 'kube-state-metrics'+: kubeStateMetrics } },
    withPodSecurityPolicy(podSecurityPolicy): { prometheus+: { podSecurityPolicy: podSecurityPolicy } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityPolicyMixin(podSecurityPolicy): { prometheus+: { podSecurityPolicy+: podSecurityPolicy } },
    withPrometheusNodeExporter(prometheusNodeExporter): { prometheus+: { 'prometheus-node-exporter': prometheusNodeExporter } },
    // **Note:** This function merges passed data with existing values
    withPrometheusNodeExporterMixin(prometheusNodeExporter): { prometheus+: { 'prometheus-node-exporter'+: prometheusNodeExporter } },
    withPrometheusPushgateway(prometheusPushgateway): { prometheus+: { 'prometheus-pushgateway': prometheusPushgateway } },
    // **Note:** This function merges passed data with existing values
    withPrometheusPushgatewayMixin(prometheusPushgateway): { prometheus+: { 'prometheus-pushgateway'+: prometheusPushgateway } },
    withRbac(rbac): { prometheus+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { prometheus+: { rbac+: rbac } },
    // Disable the default scrape jobs of the Prometheus chart. GitLab supplies its own jobs in `serverFiles."prometheus.yml".scrape_configs` below. Two sources of jobs make duplicate job names, and Prometheus does not start. Issue #6413 tracks the move of the GitLab jobs to this structure.
    withScrapeConfigs(scrapeConfigs): { prometheus+: { scrapeConfigs: scrapeConfigs } },
    // Disable the default scrape jobs of the Prometheus chart. GitLab supplies its own jobs in `serverFiles."prometheus.yml".scrape_configs` below. Two sources of jobs make duplicate job names, and Prometheus does not start. Issue #6413 tracks the move of the GitLab jobs to this structure.
    //
    // **Note:** This function merges passed data with existing values
    withScrapeConfigsMixin(scrapeConfigs): { prometheus+: { scrapeConfigs+: scrapeConfigs } },
    withServer(server): { prometheus+: { server: server } },
    withServerFiles(serverFiles): { prometheus+: { serverFiles: serverFiles } },
    // **Note:** This function merges passed data with existing values
    withServerFilesMixin(serverFiles): { prometheus+: { serverFiles+: serverFiles } },
    // **Note:** This function merges passed data with existing values
    withServerMixin(server): { prometheus+: { server+: server } },
  },
  // Values of the `registry` subchart.
  registry: {
    affinity: {
      nodeAffinity: {
        withKey(key): { registry+: { affinity+: { nodeAffinity+: { key: key } } } },
        withValues(values): { registry+: { affinity+: { nodeAffinity+: { values: values } } } },
      },
      podAntiAffinity: {
        withTopologyKey(topologyKey): { registry+: { affinity+: { podAntiAffinity+: { topologyKey: topologyKey } } } },
      },
      withNodeAffinity(nodeAffinity): { registry+: { affinity+: { nodeAffinity: nodeAffinity } } },
      // **Note:** This function merges passed data with existing values
      withNodeAffinityMixin(nodeAffinity): { registry+: { affinity+: { nodeAffinity+: nodeAffinity } } },
      withPodAntiAffinity(podAntiAffinity): { registry+: { affinity+: { podAntiAffinity: podAntiAffinity } } },
      // **Note:** This function merges passed data with existing values
      withPodAntiAffinityMixin(podAntiAffinity): { registry+: { affinity+: { podAntiAffinity+: podAntiAffinity } } },
    },
    // Enables Service, Deployment, HPA and PDB resources
    api: {
      // Default: `true`
      withEnabled(enabled): { registry+: { api+: { enabled: enabled } } },
    },
    backendTLSPolicy: {
      // Default: `""`
      withHostname(hostname): { registry+: { backendTLSPolicy+: { hostname: hostname } } },
    },
    // Envoy Gateway BackendTrafficPolicy rendered for the Registry HTTPRoute. No default spec; set `spec` to render the policy.
    backendTrafficPolicy: {
      withSpec(spec): { registry+: { backendTrafficPolicy+: { spec: spec } } },
    },
    common: {
      withLabels(labels): { registry+: { common+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { registry+: { common+: { labels+: labels } } },
    },
    // Allow to overwrite the specific security context under which the container is running.
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { registry+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { registry+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { registry+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { registry+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { registry+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { registry+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { registry+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `1000`
      withRunAsUser(runAsUser): { registry+: { containerSecurityContext+: { runAsUser: runAsUser } } },
    },
    // The metadata database is disabled by default. Legacy metadata storage is deprecated, so enable the metadata database for new registries and import existing ones. `enabled` accepts only `true` or `false`. https://docs.gitlab.com/charts/charts/registry/metadata_database/ https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#database
    database: {
      backgroundMigrations: {
        // Default: `false`
        withEnabled(enabled): { registry+: { database+: { backgroundMigrations+: { enabled: enabled } } } },
      },
      // Load balancing settings https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#loadbalancing
      loadBalancing: {
        // Default: `false`
        withEnabled(enabled): { registry+: { database+: { loadBalancing+: { enabled: enabled } } } },
      },
      // Database metrics configuration https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#metrics
      metrics: {
        // Default: `false`
        withEnabled(enabled): { registry+: { database+: { metrics+: { enabled: enabled } } } },
        // Default: `"10s"`
        withInterval(interval): { registry+: { database+: { metrics+: { interval: interval } } } },
        // Default: `"30s"`
        withLeaseDuration(leaseDuration): { registry+: { database+: { metrics+: { leaseDuration: leaseDuration } } } },
      },
      migrations: {
        // Default: `3600`
        withActiveDeadlineSeconds(activeDeadlineSeconds): { registry+: { database+: { migrations+: { activeDeadlineSeconds: activeDeadlineSeconds } } } },
        // Annotations for the job
        withAnnotations(annotations): { registry+: { database+: { migrations+: { annotations: annotations } } } },
        // Annotations for the job
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { registry+: { database+: { migrations+: { annotations+: annotations } } } },
        // Default: `6`
        withBackoffLimit(backoffLimit): { registry+: { database+: { migrations+: { backoffLimit: backoffLimit } } } },
        // Default: `true`
        withEnabled(enabled): { registry+: { database+: { migrations+: { enabled: enabled } } } },
      },
      withBackgroundMigrations(backgroundMigrations): { registry+: { database+: { backgroundMigrations: backgroundMigrations } } },
      // **Note:** This function merges passed data with existing values
      withBackgroundMigrationsMixin(backgroundMigrations): { registry+: { database+: { backgroundMigrations+: backgroundMigrations } } },
      // Default: `false`
      withConfigure(configure): { registry+: { database+: { configure: configure } } },
      // Default: `false`
      withEnabled(enabled): { registry+: { database+: { enabled: enabled } } },
      // Load balancing settings https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#loadbalancing
      withLoadBalancing(loadBalancing): { registry+: { database+: { loadBalancing: loadBalancing } } },
      // Load balancing settings https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#loadbalancing
      //
      // **Note:** This function merges passed data with existing values
      withLoadBalancingMixin(loadBalancing): { registry+: { database+: { loadBalancing+: loadBalancing } } },
      // Database metrics configuration https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#metrics
      withMetrics(metrics): { registry+: { database+: { metrics: metrics } } },
      // Database metrics configuration https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#metrics
      //
      // **Note:** This function merges passed data with existing values
      withMetricsMixin(metrics): { registry+: { database+: { metrics+: metrics } } },
      withMigrations(migrations): { registry+: { database+: { migrations: migrations } } },
      // **Note:** This function merges passed data with existing values
      withMigrationsMixin(migrations): { registry+: { database+: { migrations+: migrations } } },
      withPassword(password): { registry+: { database+: { password: password } } },
      // **Note:** This function merges passed data with existing values
      withPasswordMixin(password): { registry+: { database+: { password+: password } } },
      withSsl(ssl): { registry+: { database+: { ssl: ssl } } },
      // **Note:** This function merges passed data with existing values
      withSslMixin(ssl): { registry+: { database+: { ssl+: ssl } } },
      // Default: `"disable"`
      withSslmode(sslmode): { registry+: { database+: { sslmode: sslmode } } },
    },
    debug: {
      addr: {
        // Default: `5001`
        withPort(port): { registry+: { debug+: { addr+: { port: port } } } },
      },
      // DEPRECATED in favor of `metrics`
      prometheus: {
        // Default: `false`
        withEnabled(enabled): { registry+: { debug+: { prometheus+: { enabled: enabled } } } },
        withPath(path): { registry+: { debug+: { prometheus+: { path: path } } } },
      },
      tls: {
        // Transforms each element using the function f.
        mapClientCAs(f): { registry+: { debug+: { tls+: { clientCAs: std.map(f, super.clientCAs) } } } },
        withClientCAs(clientCAs): { registry+: { debug+: { tls+: { clientCAs: if std.isArray(v=clientCAs) then clientCAs else [clientCAs] } } } },
        // **Note:** This function appends passed data to existing values
        withClientCAsMixin(clientCAs): { registry+: { debug+: { tls+: { clientCAs+: if std.isArray(v=clientCAs) then clientCAs else [clientCAs] } } } },
        // Default: `false`
        withEnabled(enabled): { registry+: { debug+: { tls+: { enabled: enabled } } } },
        // Default: `"tls1.2"`
        withMinimumTLS(minimumTLS): { registry+: { debug+: { tls+: { minimumTLS: minimumTLS } } } },
        // Kubernetes secret, type kubernetes.io/tls
        withSecretName(secretName): { registry+: { debug+: { tls+: { secretName: secretName } } } },
      },
      withAddr(addr): { registry+: { debug+: { addr: addr } } },
      // **Note:** This function merges passed data with existing values
      withAddrMixin(addr): { registry+: { debug+: { addr+: addr } } },
      // DEPRECATED in favor of `metrics`
      withPrometheus(prometheus): { registry+: { debug+: { prometheus: prometheus } } },
      // DEPRECATED in favor of `metrics`
      //
      // **Note:** This function merges passed data with existing values
      withPrometheusMixin(prometheus): { registry+: { debug+: { prometheus+: prometheus } } },
      withTls(tls): { registry+: { debug+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { registry+: { debug+: { tls+: tls } } },
    },
    deployment: {
      livenessProbe: {
        // Default: `true`
        withEnabled(enabled): { registry+: { deployment+: { livenessProbe+: { enabled: enabled } } } },
        // Default: `3`
        withFailureThreshold(failureThreshold): { registry+: { deployment+: { livenessProbe+: { failureThreshold: failureThreshold } } } },
        // Default: `5`
        withInitialDelaySeconds(initialDelaySeconds): { registry+: { deployment+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } } },
        // Default: `"/debug/health"`
        withPath(path): { registry+: { deployment+: { livenessProbe+: { path: path } } } },
        // Default: `10`
        withPeriodSeconds(periodSeconds): { registry+: { deployment+: { livenessProbe+: { periodSeconds: periodSeconds } } } },
        // defaults to the debug port
        withPort(port): { registry+: { deployment+: { livenessProbe+: { port: port } } } },
        // Default: `1`
        withSuccessThreshold(successThreshold): { registry+: { deployment+: { livenessProbe+: { successThreshold: successThreshold } } } },
        // Default: `1`
        withTimeoutSeconds(timeoutSeconds): { registry+: { deployment+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } } },
      },
      readinessProbe: {
        // Default: `true`
        withEnabled(enabled): { registry+: { deployment+: { readinessProbe+: { enabled: enabled } } } },
        // Default: `3`
        withFailureThreshold(failureThreshold): { registry+: { deployment+: { readinessProbe+: { failureThreshold: failureThreshold } } } },
        // Default: `5`
        withInitialDelaySeconds(initialDelaySeconds): { registry+: { deployment+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } } },
        // Default: `"/debug/health"`
        withPath(path): { registry+: { deployment+: { readinessProbe+: { path: path } } } },
        // Default: `5`
        withPeriodSeconds(periodSeconds): { registry+: { deployment+: { readinessProbe+: { periodSeconds: periodSeconds } } } },
        // defaults to the debug port
        withPort(port): { registry+: { deployment+: { readinessProbe+: { port: port } } } },
        // Default: `1`
        withSuccessThreshold(successThreshold): { registry+: { deployment+: { readinessProbe+: { successThreshold: successThreshold } } } },
        // Default: `1`
        withTimeoutSeconds(timeoutSeconds): { registry+: { deployment+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } } },
      },
      withLivenessProbe(livenessProbe): { registry+: { deployment+: { livenessProbe: livenessProbe } } },
      // **Note:** This function merges passed data with existing values
      withLivenessProbeMixin(livenessProbe): { registry+: { deployment+: { livenessProbe+: livenessProbe } } },
      withReadinessProbe(readinessProbe): { registry+: { deployment+: { readinessProbe: readinessProbe } } },
      // **Note:** This function merges passed data with existing values
      withReadinessProbeMixin(readinessProbe): { registry+: { deployment+: { readinessProbe+: readinessProbe } } },
      // strategy is utilized to configure the desired upgrade approach and configuration for the deployment.  See the Kubernetes documentation related to this subject. https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy
      withStrategy(strategy): { registry+: { deployment+: { strategy: strategy } } },
      // strategy is utilized to configure the desired upgrade approach and configuration for the deployment.  See the Kubernetes documentation related to this subject. https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy
      //
      // **Note:** This function merges passed data with existing values
      withStrategyMixin(strategy): { registry+: { deployment+: { strategy+: strategy } } },
      // Default: `30`
      withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { registry+: { deployment+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } } },
    },
    gatewayRoute: {
      // Transforms each element using the function f.
      mapFilters(f): { registry+: { gatewayRoute+: { filters: std.map(f, super.filters) } } },
      timeouts: {
        // Default: `"900s"`
        withBackendRequest(backendRequest): { registry+: { gatewayRoute+: { timeouts+: { backendRequest: backendRequest } } } },
        // Default: `"900s"`
        withRequest(request): { registry+: { gatewayRoute+: { timeouts+: { request: request } } } },
      },
      withAnnotations(annotations): { registry+: { gatewayRoute+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { registry+: { gatewayRoute+: { annotations+: annotations } } },
      withEnabled(enabled): { registry+: { gatewayRoute+: { enabled: enabled } } },
      withFilters(filters): { registry+: { gatewayRoute+: { filters: if std.isArray(v=filters) then filters else [filters] } } },
      // **Note:** This function appends passed data to existing values
      withFiltersMixin(filters): { registry+: { gatewayRoute+: { filters+: if std.isArray(v=filters) then filters else [filters] } } },
      // Default: `""`
      withGatewayName(gatewayName): { registry+: { gatewayRoute+: { gatewayName: gatewayName } } },
      // Default: `""`
      withGatewayNamespace(gatewayNamespace): { registry+: { gatewayRoute+: { gatewayNamespace: gatewayNamespace } } },
      // Default: `"registry-web"`
      withSectionName(sectionName): { registry+: { gatewayRoute+: { sectionName: sectionName } } },
      withTimeouts(timeouts): { registry+: { gatewayRoute+: { timeouts: timeouts } } },
      // **Note:** This function merges passed data with existing values
      withTimeoutsMixin(timeouts): { registry+: { gatewayRoute+: { timeouts+: timeouts } } },
    },
    // The online garbage collector is only going to be enabled if the metadata database is enabled. In general, we don't want to default to disabled, since online garbage collection is designed to run continuously and should only be disabled for compelling debugging and troubleshooting reasons. https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#gc
    gc: {
      // Default: `false`
      withDisabled(disabled): { registry+: { gc+: { disabled: disabled } } },
    },
    global: {
      hosts: {
        // Default: `"example.com"`
        withDomain(domain): { registry+: { global+: { hosts+: { domain: domain } } } },
        withGitlab(gitlab): { registry+: { global+: { hosts+: { gitlab: gitlab } } } },
        // **Note:** This function merges passed data with existing values
        withGitlabMixin(gitlab): { registry+: { global+: { hosts+: { gitlab+: gitlab } } } },
        withHostSuffix(hostSuffix): { registry+: { global+: { hosts+: { hostSuffix: hostSuffix } } } },
        // Default: `true`
        withHttps(https): { registry+: { global+: { hosts+: { https: https } } } },
        withRegistry(registry): { registry+: { global+: { hosts+: { registry: registry } } } },
        // **Note:** This function merges passed data with existing values
        withRegistryMixin(registry): { registry+: { global+: { hosts+: { registry+: registry } } } },
        withTls(tls): { registry+: { global+: { hosts+: { tls: tls } } } },
        // **Note:** This function merges passed data with existing values
        withTlsMixin(tls): { registry+: { global+: { hosts+: { tls+: tls } } } },
      },
      ingress: {
        withAnnotations(annotations): { registry+: { global+: { ingress+: { annotations: annotations } } } },
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { registry+: { global+: { ingress+: { annotations+: annotations } } } },
        withEnabled(enabled): { registry+: { global+: { ingress+: { enabled: enabled } } } },
        withTls(tls): { registry+: { global+: { ingress+: { tls: tls } } } },
        // **Note:** This function merges passed data with existing values
        withTlsMixin(tls): { registry+: { global+: { ingress+: { tls+: tls } } } },
      },
      psql: {
        withSsl(ssl): { registry+: { global+: { psql+: { ssl: ssl } } } },
        // **Note:** This function merges passed data with existing values
        withSslMixin(ssl): { registry+: { global+: { psql+: { ssl+: ssl } } } },
      },
      registry: {
        withCertificate(certificate): { registry+: { global+: { registry+: { certificate: certificate } } } },
        // **Note:** This function merges passed data with existing values
        withCertificateMixin(certificate): { registry+: { global+: { registry+: { certificate+: certificate } } } },
        withDatabase(database): { registry+: { global+: { registry+: { database: database } } } },
        // **Note:** This function merges passed data with existing values
        withDatabaseMixin(database): { registry+: { global+: { registry+: { database+: database } } } },
        withHttpSecret(httpSecret): { registry+: { global+: { registry+: { httpSecret: httpSecret } } } },
        // **Note:** This function merges passed data with existing values
        withHttpSecretMixin(httpSecret): { registry+: { global+: { registry+: { httpSecret+: httpSecret } } } },
      },
      withHosts(hosts): { registry+: { global+: { hosts: hosts } } },
      // **Note:** This function merges passed data with existing values
      withHostsMixin(hosts): { registry+: { global+: { hosts+: hosts } } },
      withIngress(ingress): { registry+: { global+: { ingress: ingress } } },
      // **Note:** This function merges passed data with existing values
      withIngressMixin(ingress): { registry+: { global+: { ingress+: ingress } } },
      withPsql(psql): { registry+: { global+: { psql: psql } } },
      // **Note:** This function merges passed data with existing values
      withPsqlMixin(psql): { registry+: { global+: { psql+: psql } } },
      withRegistry(registry): { registry+: { global+: { registry: registry } } },
      // **Note:** This function merges passed data with existing values
      withRegistryMixin(registry): { registry+: { global+: { registry+: registry } } },
    },
    // https://docs.docker.com/registry/configuration/#health
    health: {
      storagedriver: {
        // Default: `false`
        withEnabled(enabled): { registry+: { health+: { storagedriver+: { enabled: enabled } } } },
        // Default: `"10s"`
        withInterval(interval): { registry+: { health+: { storagedriver+: { interval: interval } } } },
        // Default: `3`
        withThreshold(threshold): { registry+: { health+: { storagedriver+: { threshold: threshold } } } },
      },
      withStoragedriver(storagedriver): { registry+: { health+: { storagedriver: storagedriver } } },
      // **Note:** This function merges passed data with existing values
      withStoragedriverMixin(storagedriver): { registry+: { health+: { storagedriver+: storagedriver } } },
    },
    // if minReplicas is >1, shared storage MUST be used.
    hpa: {
      behavior: {
        scaleDown: {
          // Default: `300`
          withStabilizationWindowSeconds(stabilizationWindowSeconds): { registry+: { hpa+: { behavior+: { scaleDown+: { stabilizationWindowSeconds: stabilizationWindowSeconds } } } } },
        },
        withScaleDown(scaleDown): { registry+: { hpa+: { behavior+: { scaleDown: scaleDown } } } },
        // **Note:** This function merges passed data with existing values
        withScaleDownMixin(scaleDown): { registry+: { hpa+: { behavior+: { scaleDown+: scaleDown } } } },
      },
      cpu: {
        // Default: `75`
        withTargetAverageUtilization(targetAverageUtilization): { registry+: { hpa+: { cpu+: { targetAverageUtilization: targetAverageUtilization } } } },
        // Utilization or AverageValue
        //
        // Default: `"Utilization"`
        withTargetType(targetType): { registry+: { hpa+: { cpu+: { targetType: targetType } } } },
      },
      // Transforms each element using the function f.
      mapCustomMetrics(f): { registry+: { hpa+: { customMetrics: std.map(f, super.customMetrics) } } },
      withBehavior(behavior): { registry+: { hpa+: { behavior: behavior } } },
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { registry+: { hpa+: { behavior+: behavior } } },
      withCpu(cpu): { registry+: { hpa+: { cpu: cpu } } },
      // **Note:** This function merges passed data with existing values
      withCpuMixin(cpu): { registry+: { hpa+: { cpu+: cpu } } },
      // Note that the HPA is limited to autoscaling/v2beta1, autoscaling/v2beta2 and autoscaling/v2
      withCustomMetrics(customMetrics): { registry+: { hpa+: { customMetrics: if std.isArray(v=customMetrics) then customMetrics else [customMetrics] } } },
      // Note that the HPA is limited to autoscaling/v2beta1, autoscaling/v2beta2 and autoscaling/v2
      //
      // **Note:** This function appends passed data to existing values
      withCustomMetricsMixin(customMetrics): { registry+: { hpa+: { customMetrics+: if std.isArray(v=customMetrics) then customMetrics else [customMetrics] } } },
      // Default: `10`
      withMaxReplicas(maxReplicas): { registry+: { hpa+: { maxReplicas: maxReplicas } } },
      // Default: `2`
      withMinReplicas(minReplicas): { registry+: { hpa+: { minReplicas: minReplicas } } },
    },
    image: {
      // Default: `"registry.gitlab.com/gitlab-org/build/cng/gitlab-container-registry"`
      withRepository(repository): { registry+: { image+: { repository: repository } } },
      // Default: `"v4.43.0-gitlab"`
      withTag(tag): { registry+: { image+: { tag: tag } } },
    },
    ingress: {
      withAnnotations(annotations): { registry+: { ingress+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { registry+: { ingress+: { annotations+: annotations } } },
      withApiVersion(apiVersion): { registry+: { ingress+: { apiVersion: apiVersion } } },
      withConfigureCertmanager(configureCertmanager): { registry+: { ingress+: { configureCertmanager: configureCertmanager } } },
      withEnabled(enabled): { registry+: { ingress+: { enabled: enabled } } },
      // /
      withPath(path): { registry+: { ingress+: { path: path } } },
      // Default: `"0"`
      withProxyBodySize(proxyBodySize): { registry+: { ingress+: { proxyBodySize: proxyBodySize } } },
      // Default: `"off"`
      withProxyBuffering(proxyBuffering): { registry+: { ingress+: { proxyBuffering: proxyBuffering } } },
      // Default: `900`
      withProxyReadTimeout(proxyReadTimeout): { registry+: { ingress+: { proxyReadTimeout: proxyReadTimeout } } },
      withTls(tls): { registry+: { ingress+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { registry+: { ingress+: { tls+: tls } } },
    },
    // Control the InitContainer behaviors.
    init: {
      containerSecurityContext: {
        capabilities: {
          // Transforms each element using the function f.
          mapDrop(f): { registry+: { init+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          withDrop(drop): { registry+: { init+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { registry+: { init+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        // Default: `false`
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { registry+: { init+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        withCapabilities(capabilities): { registry+: { init+: { containerSecurityContext+: { capabilities: capabilities } } } },
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { registry+: { init+: { containerSecurityContext+: { capabilities+: capabilities } } } },
        // Default: `true`
        withRunAsNonRoot(runAsNonRoot): { registry+: { init+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } } },
        // Default: `1000`
        withRunAsUser(runAsUser): { registry+: { init+: { containerSecurityContext+: { runAsUser: runAsUser } } } },
      },
      resources: {
        requests: {
          // Default: `"50m"`
          withCpu(cpu): { registry+: { init+: { resources+: { requests+: { cpu: cpu } } } } },
        },
        withRequests(requests): { registry+: { init+: { resources+: { requests: requests } } } },
        // **Note:** This function merges passed data with existing values
        withRequestsMixin(requests): { registry+: { init+: { resources+: { requests+: requests } } } },
      },
      withContainerSecurityContext(containerSecurityContext): { registry+: { init+: { containerSecurityContext: containerSecurityContext } } },
      // **Note:** This function merges passed data with existing values
      withContainerSecurityContextMixin(containerSecurityContext): { registry+: { init+: { containerSecurityContext+: containerSecurityContext } } },
      withImage(image): { registry+: { init+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { registry+: { init+: { image+: image } } },
      withResources(resources): { registry+: { init+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { registry+: { init+: { resources+: resources } } },
      // When set, the configure init container runs this script with `sh` instead of rendering config.yml with gomplate.
      //
      // Default: `""`
      withScript(script): { registry+: { init+: { script: script } } },
    },
    keda: {
      // Default: `300`
      withCooldownPeriod(cooldownPeriod): { registry+: { keda+: { cooldownPeriod: cooldownPeriod } } },
      // Default: `false`
      withEnabled(enabled): { registry+: { keda+: { enabled: enabled } } },
      // See https://keda.sh/docs/2.10/concepts/scaling-deployments/#scaledobject-spec
      //
      // Default: `30`
      withPollingInterval(pollingInterval): { registry+: { keda+: { pollingInterval: pollingInterval } } },
    },
    // Configure the logging mechanism for the Container Registry as desired See https://docs.docker.com/registry/configuration/#log
    log: {
      fields: {
        // Default: `"registry"`
        withService(service): { registry+: { log+: { fields+: { service: service } } } },
      },
      withFields(fields): { registry+: { log+: { fields: fields } } },
      // **Note:** This function merges passed data with existing values
      withFieldsMixin(fields): { registry+: { log+: { fields+: fields } } },
      // Default: `"info"`
      withLevel(level): { registry+: { log+: { level: level } } },
    },
    // Registry Maintenance Settings See https://docs.docker.com/registry/configuration/#maintenance
    maintenance: {
      readonly: {
        // Enable read-only mode for Registry
        //
        // Default: `false`
        withEnabled(enabled): { registry+: { maintenance+: { readonly+: { enabled: enabled } } } },
      },
      uploadpurging: {
        // Default: `"168h"`
        withAge(age): { registry+: { maintenance+: { uploadpurging+: { age: age } } } },
        // Default: `false`
        withDryrun(dryrun): { registry+: { maintenance+: { uploadpurging+: { dryrun: dryrun } } } },
        // Default: `true`
        withEnabled(enabled): { registry+: { maintenance+: { uploadpurging+: { enabled: enabled } } } },
        // Default: `"24h"`
        withInterval(interval): { registry+: { maintenance+: { uploadpurging+: { interval: interval } } } },
      },
      withReadonly(readonly): { registry+: { maintenance+: { readonly: readonly } } },
      // **Note:** This function merges passed data with existing values
      withReadonlyMixin(readonly): { registry+: { maintenance+: { readonly+: readonly } } },
      withUploadpurging(uploadpurging): { registry+: { maintenance+: { uploadpurging: uploadpurging } } },
      // **Note:** This function merges passed data with existing values
      withUploadpurgingMixin(uploadpurging): { registry+: { maintenance+: { uploadpurging+: uploadpurging } } },
    },
    // Transforms each element using the function f.
    mapTolerations(f): { registry+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { registry+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    // The debug.addr.port is used for metrics
    metrics: {
      serviceMonitor: {
        withAdditionalLabels(additionalLabels): { registry+: { metrics+: { serviceMonitor+: { additionalLabels: additionalLabels } } } },
        // **Note:** This function merges passed data with existing values
        withAdditionalLabelsMixin(additionalLabels): { registry+: { metrics+: { serviceMonitor+: { additionalLabels+: additionalLabels } } } },
        // Default: `false`
        withEnabled(enabled): { registry+: { metrics+: { serviceMonitor+: { enabled: enabled } } } },
        withEndpointConfig(endpointConfig): { registry+: { metrics+: { serviceMonitor+: { endpointConfig: endpointConfig } } } },
        // **Note:** This function merges passed data with existing values
        withEndpointConfigMixin(endpointConfig): { registry+: { metrics+: { serviceMonitor+: { endpointConfig+: endpointConfig } } } },
      },
      // Default: `false`
      withEnabled(enabled): { registry+: { metrics+: { enabled: enabled } } },
      // Default: `"/metrics"`
      withPath(path): { registry+: { metrics+: { path: path } } },
      withServiceMonitor(serviceMonitor): { registry+: { metrics+: { serviceMonitor: serviceMonitor } } },
      // **Note:** This function merges passed data with existing values
      withServiceMonitorMixin(serviceMonitor): { registry+: { metrics+: { serviceMonitor+: serviceMonitor } } },
    },
    middleware: {
      // Transforms each element using the function f.
      mapStorage(f): { registry+: { middleware+: { storage: std.map(f, super.storage) } } },
      // See https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#middleware
      withStorage(storage): { registry+: { middleware+: { storage: if std.isArray(v=storage) then storage else [storage] } } },
      // See https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#middleware
      //
      // **Note:** This function appends passed data to existing values
      withStorageMixin(storage): { registry+: { middleware+: { storage+: if std.isArray(v=storage) then storage else [storage] } } },
    },
    networkpolicy: {
      egress: {
        // Transforms each element using the function f.
        mapRules(f): { registry+: { networkpolicy+: { egress+: { rules: std.map(f, super.rules) } } } },
        // Default: `false`
        withEnabled(enabled): { registry+: { networkpolicy+: { egress+: { enabled: enabled } } } },
        withRules(rules): { registry+: { networkpolicy+: { egress+: { rules: if std.isArray(v=rules) then rules else [rules] } } } },
        // **Note:** This function appends passed data to existing values
        withRulesMixin(rules): { registry+: { networkpolicy+: { egress+: { rules+: if std.isArray(v=rules) then rules else [rules] } } } },
      },
      ingress: {
        // Transforms each element using the function f.
        mapRules(f): { registry+: { networkpolicy+: { ingress+: { rules: std.map(f, super.rules) } } } },
        // Default: `false`
        withEnabled(enabled): { registry+: { networkpolicy+: { ingress+: { enabled: enabled } } } },
        withRules(rules): { registry+: { networkpolicy+: { ingress+: { rules: if std.isArray(v=rules) then rules else [rules] } } } },
        // **Note:** This function appends passed data to existing values
        withRulesMixin(rules): { registry+: { networkpolicy+: { ingress+: { rules+: if std.isArray(v=rules) then rules else [rules] } } } },
      },
      withAnnotations(annotations): { registry+: { networkpolicy+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { registry+: { networkpolicy+: { annotations+: annotations } } },
      withEgress(egress): { registry+: { networkpolicy+: { egress: egress } } },
      // **Note:** This function merges passed data with existing values
      withEgressMixin(egress): { registry+: { networkpolicy+: { egress+: egress } } },
      // Default: `false`
      withEnabled(enabled): { registry+: { networkpolicy+: { enabled: enabled } } },
      withIngress(ingress): { registry+: { networkpolicy+: { ingress: ingress } } },
      // **Note:** This function merges passed data with existing values
      withIngressMixin(ingress): { registry+: { networkpolicy+: { ingress+: ingress } } },
    },
    // Disable continuous profiling by default https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#profiling keyfile is provided via secrets, and serviceversion will be image.tag
    profiling: {
      stackdriver: {
        withCredentials(credentials): { registry+: { profiling+: { stackdriver+: { credentials: credentials } } } },
        // **Note:** This function merges passed data with existing values
        withCredentialsMixin(credentials): { registry+: { profiling+: { stackdriver+: { credentials+: credentials } } } },
        // Default: `false`
        withEnabled(enabled): { registry+: { profiling+: { stackdriver+: { enabled: enabled } } } },
      },
      withStackdriver(stackdriver): { registry+: { profiling+: { stackdriver: stackdriver } } },
      // **Note:** This function merges passed data with existing values
      withStackdriverMixin(stackdriver): { registry+: { profiling+: { stackdriver+: stackdriver } } },
    },
    rateLimiter: {
      // Enable rate limiting for the container registry
      //
      // Default: `false`
      withEnabled(enabled): { registry+: { rateLimiter+: { enabled: enabled } } },
    },
    redis: {
      // Redis cache to be used in conjunction with the metadata database. https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#cache-1
      cache: {
        password: {
          // Default: `false`
          withEnabled(enabled): { registry+: { redis+: { cache+: { password+: { enabled: enabled } } } } },
        },
        // Default: `false`
        withEnabled(enabled): { registry+: { redis+: { cache+: { enabled: enabled } } } },
        withPassword(password): { registry+: { redis+: { cache+: { password: password } } } },
        // **Note:** This function merges passed data with existing values
        withPasswordMixin(password): { registry+: { redis+: { cache+: { password+: password } } } },
      },
      // Redis load balancing connection settings https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md?ref_type=heads#loadbalancing-1
      loadBalancing: {
        password: {
          // Default: `false`
          withEnabled(enabled): { registry+: { redis+: { loadBalancing+: { password+: { enabled: enabled } } } } },
        },
        // Default: `false`
        withEnabled(enabled): { registry+: { redis+: { loadBalancing+: { enabled: enabled } } } },
        withPassword(password): { registry+: { redis+: { loadBalancing+: { password: password } } } },
        // **Note:** This function merges passed data with existing values
        withPasswordMixin(password): { registry+: { redis+: { loadBalancing+: { password+: password } } } },
      },
      // Redis rate-limiter connection settings https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md?ref_type=heads#ratelimiter
      rateLimiting: {
        password: {
          // Default: `false`
          withEnabled(enabled): { registry+: { redis+: { rateLimiting+: { password+: { enabled: enabled } } } } },
        },
        // Default: `false`
        withEnabled(enabled): { registry+: { redis+: { rateLimiting+: { enabled: enabled } } } },
        withPassword(password): { registry+: { redis+: { rateLimiting+: { password: password } } } },
        // **Note:** This function merges passed data with existing values
        withPasswordMixin(password): { registry+: { redis+: { rateLimiting+: { password+: password } } } },
      },
      // Redis cache to be used in conjunction with the metadata database. https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#cache-1
      withCache(cache): { registry+: { redis+: { cache: cache } } },
      // Redis cache to be used in conjunction with the metadata database. https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#cache-1
      //
      // **Note:** This function merges passed data with existing values
      withCacheMixin(cache): { registry+: { redis+: { cache+: cache } } },
      // Redis load balancing connection settings https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md?ref_type=heads#loadbalancing-1
      withLoadBalancing(loadBalancing): { registry+: { redis+: { loadBalancing: loadBalancing } } },
      // Redis load balancing connection settings https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md?ref_type=heads#loadbalancing-1
      //
      // **Note:** This function merges passed data with existing values
      withLoadBalancingMixin(loadBalancing): { registry+: { redis+: { loadBalancing+: loadBalancing } } },
      // Redis rate-limiter connection settings https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md?ref_type=heads#ratelimiter
      withRateLimiting(rateLimiting): { registry+: { redis+: { rateLimiting: rateLimiting } } },
      // Redis rate-limiter connection settings https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md?ref_type=heads#ratelimiter
      //
      // **Note:** This function merges passed data with existing values
      withRateLimitingMixin(rateLimiting): { registry+: { redis+: { rateLimiting+: rateLimiting } } },
    },
    // Disable reporting by default https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#reporting
    reporting: {
      sentry: {
        // Default: `false`
        withEnabled(enabled): { registry+: { reporting+: { sentry+: { enabled: enabled } } } },
      },
      withSentry(sentry): { registry+: { reporting+: { sentry: sentry } } },
      // **Note:** This function merges passed data with existing values
      withSentryMixin(sentry): { registry+: { reporting+: { sentry+: sentry } } },
    },
    // define some sane resource requests and limitations
    resources: {
      requests: {
        // Default: `"50m"`
        withCpu(cpu): { registry+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"32Mi"`
        withMemory(memory): { registry+: { resources+: { requests+: { memory: memory } } } },
      },
      withRequests(requests): { registry+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { registry+: { resources+: { requests+: requests } } },
    },
    // Allow to overwrite under which User and Group the Pod will be running.
    securityContext: {
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { registry+: { securityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `1000`
      withFsGroup(fsGroup): { registry+: { securityContext+: { fsGroup: fsGroup } } },
      // Default: `1000`
      withRunAsUser(runAsUser): { registry+: { securityContext+: { runAsUser: runAsUser } } },
      withSeccompProfile(seccompProfile): { registry+: { securityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { registry+: { securityContext+: { seccompProfile+: seccompProfile } } },
    },
    service: {
      withClusterIP(clusterIP): { registry+: { service+: { clusterIP: clusterIP } } },
      // Default: `5000`
      withExternalPort(externalPort): { registry+: { service+: { externalPort: externalPort } } },
      // Default: `5000`
      withInternalPort(internalPort): { registry+: { service+: { internalPort: internalPort } } },
      withLoadBalancerIP(loadBalancerIP): { registry+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Default: `"registry"`
      withName(name): { registry+: { service+: { name: name } } },
      // Default: `"ClusterIP"`
      withType(type): { registry+: { service+: { type: type } } },
    },
    serviceAccount: {
      // Default: `false`
      withCreate(create): { registry+: { serviceAccount+: { create: create } } },
    },
    // Configure TLS on the instance itself
    tls: {
      // Transforms each element using the function f.
      mapClientCAs(f): { registry+: { tls+: { clientCAs: std.map(f, super.clientCAs) } } },
      // Kubernetes secret, type Opaque, with `ca.crt` key
      withCaSecretName(caSecretName): { registry+: { tls+: { caSecretName: caSecretName } } },
      withClientCAs(clientCAs): { registry+: { tls+: { clientCAs: if std.isArray(v=clientCAs) then clientCAs else [clientCAs] } } },
      // **Note:** This function appends passed data to existing values
      withClientCAsMixin(clientCAs): { registry+: { tls+: { clientCAs+: if std.isArray(v=clientCAs) then clientCAs else [clientCAs] } } },
      // Default: `false`
      withEnabled(enabled): { registry+: { tls+: { enabled: enabled } } },
      // Default: `"tls1.2"`
      withMinimumTLS(minimumTLS): { registry+: { tls+: { minimumTLS: minimumTLS } } },
      // Kubernetes secret, type kubernetes.io/tls
      withSecretName(secretName): { registry+: { tls+: { secretName: secretName } } },
      // NGINX Ingress related
      //
      // Default: `true`
      withVerify(verify): { registry+: { tls+: { verify: verify } } },
    },
    // Enable the registry to accept windows based docker images See https://github.com/docker/distribution/issues/2795
    validation: {
      manifests: {
        urls: {
          // Transforms each element using the function f.
          mapAllow(f): { registry+: { validation+: { manifests+: { urls+: { allow: std.map(f, super.allow) } } } } },
          // Transforms each element using the function f.
          mapDeny(f): { registry+: { validation+: { manifests+: { urls+: { deny: std.map(f, super.deny) } } } } },
          withAllow(allow): { registry+: { validation+: { manifests+: { urls+: { allow: if std.isArray(v=allow) then allow else [allow] } } } } },
          // **Note:** This function appends passed data to existing values
          withAllowMixin(allow): { registry+: { validation+: { manifests+: { urls+: { allow+: if std.isArray(v=allow) then allow else [allow] } } } } },
          withDeny(deny): { registry+: { validation+: { manifests+: { urls+: { deny: if std.isArray(v=deny) then deny else [deny] } } } } },
          // **Note:** This function appends passed data to existing values
          withDenyMixin(deny): { registry+: { validation+: { manifests+: { urls+: { deny+: if std.isArray(v=deny) then deny else [deny] } } } } },
        },
        // Default: `0`
        withPayloadsizelimit(payloadsizelimit): { registry+: { validation+: { manifests+: { payloadsizelimit: payloadsizelimit } } } },
        // Default: `0`
        withReferencelimit(referencelimit): { registry+: { validation+: { manifests+: { referencelimit: referencelimit } } } },
        withUrls(urls): { registry+: { validation+: { manifests+: { urls: urls } } } },
        // **Note:** This function merges passed data with existing values
        withUrlsMixin(urls): { registry+: { validation+: { manifests+: { urls+: urls } } } },
      },
      // Default: `true`
      withDisabled(disabled): { registry+: { validation+: { disabled: disabled } } },
      withManifests(manifests): { registry+: { validation+: { manifests: manifests } } },
      // **Note:** This function merges passed data with existing values
      withManifestsMixin(manifests): { registry+: { validation+: { manifests+: manifests } } },
    },
    withAffinity(affinity): { registry+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { registry+: { affinity+: affinity } },
    withAnnotations(annotations): { registry+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { registry+: { annotations+: annotations } },
    // Enables Service, Deployment, HPA and PDB resources
    withApi(api): { registry+: { api: api } },
    // Enables Service, Deployment, HPA and PDB resources
    //
    // **Note:** This function merges passed data with existing values
    withApiMixin(api): { registry+: { api+: api } },
    // Must to be `false` to support Windows clients See https://gitlab.com/gitlab-org/omnibus-gitlab/-/issues/3964
    //
    // Default: `false`
    withAuthAutoRedirect(authAutoRedirect): { registry+: { authAutoRedirect: authAutoRedirect } },
    // Protocol/Host only. '/jwt/auth' will be appended.
    withAuthEndpoint(authEndpoint): { registry+: { authEndpoint: authEndpoint } },
    withBackendTLSPolicy(backendTLSPolicy): { registry+: { backendTLSPolicy: backendTLSPolicy } },
    // **Note:** This function merges passed data with existing values
    withBackendTLSPolicyMixin(backendTLSPolicy): { registry+: { backendTLSPolicy+: backendTLSPolicy } },
    // Envoy Gateway BackendTrafficPolicy rendered for the Registry HTTPRoute. No default spec; set `spec` to render the policy.
    withBackendTrafficPolicy(backendTrafficPolicy): { registry+: { backendTrafficPolicy: backendTrafficPolicy } },
    // Envoy Gateway BackendTrafficPolicy rendered for the Registry HTTPRoute. No default spec; set `spec` to render the policy.
    //
    // **Note:** This function merges passed data with existing values
    withBackendTrafficPolicyMixin(backendTrafficPolicy): { registry+: { backendTrafficPolicy+: backendTrafficPolicy } },
    withCommon(common): { registry+: { common: common } },
    // **Note:** This function merges passed data with existing values
    withCommonMixin(common): { registry+: { common+: common } },
    // Allow to overwrite the specific security context under which the container is running.
    withContainerSecurityContext(containerSecurityContext): { registry+: { containerSecurityContext: containerSecurityContext } },
    // Allow to overwrite the specific security context under which the container is running.
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { registry+: { containerSecurityContext+: containerSecurityContext } },
    // The metadata database is disabled by default. Legacy metadata storage is deprecated, so enable the metadata database for new registries and import existing ones. `enabled` accepts only `true` or `false`. https://docs.gitlab.com/charts/charts/registry/metadata_database/ https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#database
    withDatabase(database): { registry+: { database: database } },
    // The metadata database is disabled by default. Legacy metadata storage is deprecated, so enable the metadata database for new registries and import existing ones. `enabled` accepts only `true` or `false`. https://docs.gitlab.com/charts/charts/registry/metadata_database/ https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#database
    //
    // **Note:** This function merges passed data with existing values
    withDatabaseMixin(database): { registry+: { database+: database } },
    withDebug(debug): { registry+: { debug: debug } },
    // **Note:** This function merges passed data with existing values
    withDebugMixin(debug): { registry+: { debug+: debug } },
    withDeployment(deployment): { registry+: { deployment: deployment } },
    // **Note:** This function merges passed data with existing values
    withDeploymentMixin(deployment): { registry+: { deployment+: deployment } },
    // Pod-level DNS configuration. Overrides `global.dnsConfig` when set. See https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config
    withDnsConfig(dnsConfig): { registry+: { dnsConfig: dnsConfig } },
    // Pod-level DNS configuration. Overrides `global.dnsConfig` when set. See https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { registry+: { dnsConfig+: dnsConfig } },
    // Amount of time to wait for HTTP connections to drain after receiving a SIGTERM signal
    //
    // Default: `"0"`
    withDraintimeout(draintimeout): { registry+: { draintimeout: draintimeout } },
    // Enable/Disable Chart
    //
    // Default: `true`
    withEnabled(enabled): { registry+: { enabled: enabled } },
    withGatewayRoute(gatewayRoute): { registry+: { gatewayRoute: gatewayRoute } },
    // **Note:** This function merges passed data with existing values
    withGatewayRouteMixin(gatewayRoute): { registry+: { gatewayRoute+: gatewayRoute } },
    // The online garbage collector is only going to be enabled if the metadata database is enabled. In general, we don't want to default to disabled, since online garbage collection is designed to run continuously and should only be disabled for compelling debugging and troubleshooting reasons. https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#gc
    withGc(gc): { registry+: { gc: gc } },
    // The online garbage collector is only going to be enabled if the metadata database is enabled. In general, we don't want to default to disabled, since online garbage collection is designed to run continuously and should only be disabled for compelling debugging and troubleshooting reasons. https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#gc
    //
    // **Note:** This function merges passed data with existing values
    withGcMixin(gc): { registry+: { gc+: gc } },
    withGlobal(global): { registry+: { global: global } },
    // **Note:** This function merges passed data with existing values
    withGlobalMixin(global): { registry+: { global+: global } },
    // https://docs.docker.com/registry/configuration/#health
    withHealth(health): { registry+: { health: health } },
    // https://docs.docker.com/registry/configuration/#health
    //
    // **Note:** This function merges passed data with existing values
    withHealthMixin(health): { registry+: { health+: health } },
    // if minReplicas is >1, shared storage MUST be used.
    withHpa(hpa): { registry+: { hpa: hpa } },
    // if minReplicas is >1, shared storage MUST be used.
    //
    // **Note:** This function merges passed data with existing values
    withHpaMixin(hpa): { registry+: { hpa+: hpa } },
    withImage(image): { registry+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { registry+: { image+: image } },
    withIngress(ingress): { registry+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { registry+: { ingress+: ingress } },
    // Control the InitContainer behaviors.
    withInit(init): { registry+: { init: init } },
    // Control the InitContainer behaviors.
    //
    // **Note:** This function merges passed data with existing values
    withInitMixin(init): { registry+: { init+: init } },
    withKeda(keda): { registry+: { keda: keda } },
    // **Note:** This function merges passed data with existing values
    withKedaMixin(keda): { registry+: { keda+: keda } },
    // Configure the logging mechanism for the Container Registry as desired See https://docs.docker.com/registry/configuration/#log
    withLog(log): { registry+: { log: log } },
    // Configure the logging mechanism for the Container Registry as desired See https://docs.docker.com/registry/configuration/#log
    //
    // **Note:** This function merges passed data with existing values
    withLogMixin(log): { registry+: { log+: log } },
    // Registry Maintenance Settings See https://docs.docker.com/registry/configuration/#maintenance
    withMaintenance(maintenance): { registry+: { maintenance: maintenance } },
    // Registry Maintenance Settings See https://docs.docker.com/registry/configuration/#maintenance
    //
    // **Note:** This function merges passed data with existing values
    withMaintenanceMixin(maintenance): { registry+: { maintenance+: maintenance } },
    // Default: `1`
    withMaxUnavailable(maxUnavailable): { registry+: { maxUnavailable: maxUnavailable } },
    // The debug.addr.port is used for metrics
    withMetrics(metrics): { registry+: { metrics: metrics } },
    // The debug.addr.port is used for metrics
    //
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { registry+: { metrics+: metrics } },
    withMiddleware(middleware): { registry+: { middleware: middleware } },
    // **Note:** This function merges passed data with existing values
    withMiddlewareMixin(middleware): { registry+: { middleware+: middleware } },
    withNetworkpolicy(networkpolicy): { registry+: { networkpolicy: networkpolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkpolicyMixin(networkpolicy): { registry+: { networkpolicy+: networkpolicy } },
    // Node labels for pod assignment
    withNodeSelector(nodeSelector): { registry+: { nodeSelector: nodeSelector } },
    // Node labels for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { registry+: { nodeSelector+: nodeSelector } },
    withPodLabels(podLabels): { registry+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { registry+: { podLabels+: podLabels } },
    // Priority class assigned to pods
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { registry+: { priorityClassName: priorityClassName } },
    // Disable continuous profiling by default https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#profiling keyfile is provided via secrets, and serviceversion will be image.tag
    withProfiling(profiling): { registry+: { profiling: profiling } },
    // Disable continuous profiling by default https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#profiling keyfile is provided via secrets, and serviceversion will be image.tag
    //
    // **Note:** This function merges passed data with existing values
    withProfilingMixin(profiling): { registry+: { profiling+: profiling } },
    withRateLimiter(rateLimiter): { registry+: { rateLimiter: rateLimiter } },
    // **Note:** This function merges passed data with existing values
    withRateLimiterMixin(rateLimiter): { registry+: { rateLimiter+: rateLimiter } },
    withRedis(redis): { registry+: { redis: redis } },
    // **Note:** This function merges passed data with existing values
    withRedisMixin(redis): { registry+: { redis+: redis } },
    // Enable the registry to return relative URLs in Location headers
    //
    // Default: `false`
    withRelativeurls(relativeurls): { registry+: { relativeurls: relativeurls } },
    // Disable reporting by default https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#reporting
    withReporting(reporting): { registry+: { reporting: reporting } },
    // Disable reporting by default https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs/configuration.md#reporting
    //
    // **Note:** This function merges passed data with existing values
    withReportingMixin(reporting): { registry+: { reporting+: reporting } },
    // define some sane resource requests and limitations
    withResources(resources): { registry+: { resources: resources } },
    // define some sane resource requests and limitations
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { registry+: { resources+: resources } },
    // Allow to overwrite under which User and Group the Pod will be running.
    withSecurityContext(securityContext): { registry+: { securityContext: securityContext } },
    // Allow to overwrite under which User and Group the Pod will be running.
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { registry+: { securityContext+: securityContext } },
    withService(service): { registry+: { service: service } },
    withServiceAccount(serviceAccount): { registry+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { registry+: { serviceAccount+: serviceAccount } },
    withServiceLabels(serviceLabels): { registry+: { serviceLabels: serviceLabels } },
    // **Note:** This function merges passed data with existing values
    withServiceLabelsMixin(serviceLabels): { registry+: { serviceLabels+: serviceLabels } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { registry+: { service+: service } },
    withStorage(storage): { registry+: { storage: storage } },
    // **Note:** This function merges passed data with existing values
    withStorageMixin(storage): { registry+: { storage+: storage } },
    // Configure TLS on the instance itself
    withTls(tls): { registry+: { tls: tls } },
    // Configure TLS on the instance itself
    //
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { registry+: { tls+: tls } },
    // Do not change this
    //
    // Default: `"container_registry"`
    withTokenService(tokenService): { registry+: { tokenService: tokenService } },
    // Support for tolerations for pod scheduling
    withTolerations(tolerations): { registry+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Support for tolerations for pod scheduling
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { registry+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology spread constraints rely on node labels to identify the topology domain(s) that each Node is in.
    withTopologySpreadConstraints(topologySpreadConstraints): { registry+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology spread constraints rely on node labels to identify the topology domain(s) that each Node is in.
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { registry+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Enable the registry to accept windows based docker images See https://github.com/docker/distribution/issues/2795
    withValidation(validation): { registry+: { validation: validation } },
    // Enable the registry to accept windows based docker images See https://github.com/docker/distribution/issues/2795
    //
    // **Note:** This function merges passed data with existing values
    withValidationMixin(validation): { registry+: { validation+: validation } },
  },
  // Automatic shared secret generation https://docs.gitlab.com/charts/installation/secrets https://docs.gitlab.com/charts/charts/shared-secrets/
  sharedSecrets: {
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { 'shared-secrets'+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { 'shared-secrets'+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { 'shared-secrets'+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { 'shared-secrets'+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { 'shared-secrets'+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { 'shared-secrets'+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { 'shared-secrets'+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
    },
    // Transforms each element using the function f.
    mapTolerations(f): { 'shared-secrets'+: { tolerations: std.map(f, super.tolerations) } },
    rbac: {
      // Default: `true`
      withCreate(create): { 'shared-secrets'+: { rbac+: { create: create } } },
    },
    resources: {
      requests: {
        // Default: `"50m"`
        withCpu(cpu): { 'shared-secrets'+: { resources+: { requests+: { cpu: cpu } } } },
      },
      withRequests(requests): { 'shared-secrets'+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { 'shared-secrets'+: { resources+: { requests+: requests } } },
    },
    securityContext: {
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { 'shared-secrets'+: { securityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `65534`
      withFsGroup(fsGroup): { 'shared-secrets'+: { securityContext+: { fsGroup: fsGroup } } },
      // in debian/alpine based images, this is `nobody:nogroup`
      //
      // Default: `65534`
      withRunAsUser(runAsUser): { 'shared-secrets'+: { securityContext+: { runAsUser: runAsUser } } },
      withSeccompProfile(seccompProfile): { 'shared-secrets'+: { securityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { 'shared-secrets'+: { securityContext+: { seccompProfile+: seccompProfile } } },
    },
    selfsign: {
      image: {
        // Default: `"registry.gitlab.com/gitlab-org/build/cng/cfssl-self-sign"`
        withRepository(repository): { 'shared-secrets'+: { selfsign+: { image+: { repository: repository } } } },
      },
      // Default: `"GitLab Helm Chart"`
      withCaSubject(caSubject): { 'shared-secrets'+: { selfsign+: { caSubject: caSubject } } },
      // Default: `"3650d"`
      withExpiry(expiry): { 'shared-secrets'+: { selfsign+: { expiry: expiry } } },
      withImage(image): { 'shared-secrets'+: { selfsign+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { 'shared-secrets'+: { selfsign+: { image+: image } } },
      // Default: `"rsa"`
      withKeyAlgorithm(keyAlgorithm): { 'shared-secrets'+: { selfsign+: { keyAlgorithm: keyAlgorithm } } },
      // Default: `"4096"`
      withKeySize(keySize): { 'shared-secrets'+: { selfsign+: { keySize: keySize } } },
    },
    serviceAccount: {
      // Default: `true`
      withCreate(create): { 'shared-secrets'+: { serviceAccount+: { create: create } } },
      // Default: `true`
      withEnabled(enabled): { 'shared-secrets'+: { serviceAccount+: { enabled: enabled } } },
      // Specify a pre-existing ServiceAccount name
      withName(name): { 'shared-secrets'+: { serviceAccount+: { name: name } } },
    },
    withAnnotations(annotations): { 'shared-secrets'+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { 'shared-secrets'+: { annotations+: annotations } },
    withContainerSecurityContext(containerSecurityContext): { 'shared-secrets'+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { 'shared-secrets'+: { containerSecurityContext+: containerSecurityContext } },
    // Pod-level DNS configuration. Overrides `global.dnsConfig` when set. See https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config
    withDnsConfig(dnsConfig): { 'shared-secrets'+: { dnsConfig: dnsConfig } },
    // Pod-level DNS configuration. Overrides `global.dnsConfig` when set. See https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { 'shared-secrets'+: { dnsConfig+: dnsConfig } },
    // Default: `true`
    withEnabled(enabled): { 'shared-secrets'+: { enabled: enabled } },
    // Default: `"production"`
    withEnv(env): { 'shared-secrets'+: { env: env } },
    withPodLabels(podLabels): { 'shared-secrets'+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { 'shared-secrets'+: { podLabels+: podLabels } },
    // Which backend provisions the generated secrets. job        - the pre-install/pre-upgrade hook Job runs the generation script controller - render an apps.gitlab.com/v2alpha1 GitLabSecrets resource and let a controller generate the values. Requires the GitLab Operator. `enabled: false` disables provisioning entirely, regardless of this setting.
    //
    // Default: `"job"`
    withProvider(provider): { 'shared-secrets'+: { provider: provider } },
    withRbac(rbac): { 'shared-secrets'+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { 'shared-secrets'+: { rbac+: rbac } },
    withResources(resources): { 'shared-secrets'+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { 'shared-secrets'+: { resources+: resources } },
    withSecurityContext(securityContext): { 'shared-secrets'+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { 'shared-secrets'+: { securityContext+: securityContext } },
    withSelfsign(selfsign): { 'shared-secrets'+: { selfsign: selfsign } },
    // **Note:** This function merges passed data with existing values
    withSelfsignMixin(selfsign): { 'shared-secrets'+: { selfsign+: selfsign } },
    withServiceAccount(serviceAccount): { 'shared-secrets'+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { 'shared-secrets'+: { serviceAccount+: serviceAccount } },
    withTolerations(tolerations): { 'shared-secrets'+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { 'shared-secrets'+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
  },
  traefik: {
    ports: {
      gitlabShell: {
        // Default: `true`
        withExpose(expose): { traefik+: { ports+: { 'gitlab-shell'+: { expose: expose } } } },
        // Default: `22`
        withExposedPort(exposedPort): { traefik+: { ports+: { 'gitlab-shell'+: { exposedPort: exposedPort } } } },
        // Default: `2222`
        withPort(port): { traefik+: { ports+: { 'gitlab-shell'+: { port: port } } } },
      },
      withGitlabShell(gitlabShell): { traefik+: { ports+: { 'gitlab-shell': gitlabShell } } },
      // **Note:** This function merges passed data with existing values
      withGitlabShellMixin(gitlabShell): { traefik+: { ports+: { 'gitlab-shell'+: gitlabShell } } },
    },
    // Default: `false`
    withInstall(install): { traefik+: { install: install } },
    withPorts(ports): { traefik+: { ports: ports } },
    // **Note:** This function merges passed data with existing values
    withPortsMixin(ports): { traefik+: { ports+: ports } },
  },
  upgradeCheck: {
    // Allow to overwrite the specific security context under which the container is running.
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { upgradeCheck+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { upgradeCheck+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { upgradeCheck+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { upgradeCheck+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { upgradeCheck+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { upgradeCheck+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { upgradeCheck+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `65534`
      withRunAsUser(runAsUser): { upgradeCheck+: { containerSecurityContext+: { runAsUser: runAsUser } } },
    },
    // Transforms each element using the function f.
    mapTolerations(f): { upgradeCheck+: { tolerations: std.map(f, super.tolerations) } },
    resources: {
      requests: {
        // Default: `"50m"`
        withCpu(cpu): { upgradeCheck+: { resources+: { requests+: { cpu: cpu } } } },
      },
      withRequests(requests): { upgradeCheck+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { upgradeCheck+: { resources+: { requests+: requests } } },
    },
    securityContext: {
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { upgradeCheck+: { securityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `65534`
      withFsGroup(fsGroup): { upgradeCheck+: { securityContext+: { fsGroup: fsGroup } } },
      // in alpine/debian/busybox based images, this is `nobody:nogroup`
      //
      // Default: `65534`
      withRunAsUser(runAsUser): { upgradeCheck+: { securityContext+: { runAsUser: runAsUser } } },
      withSeccompProfile(seccompProfile): { upgradeCheck+: { securityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { upgradeCheck+: { securityContext+: { seccompProfile+: seccompProfile } } },
    },
    withAnnotations(annotations): { upgradeCheck+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { upgradeCheck+: { annotations+: annotations } },
    withConfigMapAnnotations(configMapAnnotations): { upgradeCheck+: { configMapAnnotations: configMapAnnotations } },
    // **Note:** This function merges passed data with existing values
    withConfigMapAnnotationsMixin(configMapAnnotations): { upgradeCheck+: { configMapAnnotations+: configMapAnnotations } },
    // Allow to overwrite the specific security context under which the container is running.
    withContainerSecurityContext(containerSecurityContext): { upgradeCheck+: { containerSecurityContext: containerSecurityContext } },
    // Allow to overwrite the specific security context under which the container is running.
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { upgradeCheck+: { containerSecurityContext+: containerSecurityContext } },
    // Pod-level DNS configuration. Overrides `global.dnsConfig` when set. See https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config
    withDnsConfig(dnsConfig): { upgradeCheck+: { dnsConfig: dnsConfig } },
    // Pod-level DNS configuration. Overrides `global.dnsConfig` when set. See https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { upgradeCheck+: { dnsConfig+: dnsConfig } },
    // Default: `true`
    withEnabled(enabled): { upgradeCheck+: { enabled: enabled } },
    withImage(image): { upgradeCheck+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { upgradeCheck+: { image+: image } },
    // Default: `""`
    withPriorityClassName(priorityClassName): { upgradeCheck+: { priorityClassName: priorityClassName } },
    withResources(resources): { upgradeCheck+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { upgradeCheck+: { resources+: resources } },
    withSecurityContext(securityContext): { upgradeCheck+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { upgradeCheck+: { securityContext+: securityContext } },
    withTolerations(tolerations): { upgradeCheck+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { upgradeCheck+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
  },
  // Installation & configuration of ai-gateway The ai-gateway chart deploys the HTTP API (for AI features like code suggestions) and the gRPC duo-workflow-service as separate Deployments, each with its own Service: <release>-ai-gateway-api and <release>-ai-gateway-duo-workflow (port 50052). Service discovery settings are under global.ai-gateway above.
  withAiGateway(aiGateway): { 'ai-gateway': aiGateway },
  // Installation & configuration of ai-gateway The ai-gateway chart deploys the HTTP API (for AI features like code suggestions) and the gRPC duo-workflow-service as separate Deployments, each with its own Service: <release>-ai-gateway-api and <release>-ai-gateway-duo-workflow (port 50052). Service discovery settings are under global.ai-gateway above.
  //
  // **Note:** This function merges passed data with existing values
  withAiGatewayMixin(aiGateway): { 'ai-gateway'+: aiGateway },
  // Configuration of jetstack/cert-manager
  withCertmanager(certmanager): { certmanager: certmanager },
  // Values of the `certmanager-issuer` subchart.
  withCertmanagerIssuer(certmanagerIssuer): { 'certmanager-issuer': certmanagerIssuer },
  // Values of the `certmanager-issuer` subchart.
  //
  // **Note:** This function merges passed data with existing values
  withCertmanagerIssuerMixin(certmanagerIssuer): { 'certmanager-issuer'+: certmanagerIssuer },
  // Configuration of jetstack/cert-manager
  //
  // **Note:** This function merges passed data with existing values
  withCertmanagerMixin(certmanager): { certmanager+: certmanager },
  withEnvoyGateway(envoyGateway): { 'envoy-gateway': envoyGateway },
  // **Note:** This function merges passed data with existing values
  withEnvoyGatewayMixin(envoyGateway): { 'envoy-gateway'+: envoyGateway },
  withGatewayApiResources(gatewayApiResources): { gatewayApiResources: gatewayApiResources },
  // **Note:** This function merges passed data with existing values
  withGatewayApiResourcesMixin(gatewayApiResources): { gatewayApiResources+: gatewayApiResources },
  // Settings for individual sub-charts under GitLab
  withGitlab(gitlab): { gitlab: gitlab },
  // Settings for individual sub-charts under GitLab
  //
  // **Note:** This function merges passed data with existing values
  withGitlabMixin(gitlab): { gitlab+: gitlab },
  // Installation & configuration of gitlab/gitlab-runner See dependencies in Chart.yaml for current version
  withGitlabRunner(gitlabRunner): { 'gitlab-runner': gitlabRunner },
  // Installation & configuration of gitlab/gitlab-runner See dependencies in Chart.yaml for current version
  //
  // **Note:** This function merges passed data with existing values
  withGitlabRunnerMixin(gitlabRunner): { 'gitlab-runner'+: gitlabRunner },
  // Installation & configuration of gitlab/gitlab-zoekt
  withGitlabZoekt(gitlabZoekt): { 'gitlab-zoekt': gitlabZoekt },
  // Installation & configuration of gitlab/gitlab-zoekt
  //
  // **Note:** This function merges passed data with existing values
  withGitlabZoektMixin(gitlabZoekt): { 'gitlab-zoekt'+: gitlabZoekt },
  // The global properties are used to configure multiple charts at once. https://docs.gitlab.com/charts/charts/globals
  withGlobal(global): { global: global },
  // The global properties are used to configure multiple charts at once. https://docs.gitlab.com/charts/charts/globals
  //
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  withHaproxy(haproxy): { haproxy: haproxy },
  // **Note:** This function merges passed data with existing values
  withHaproxyMixin(haproxy): { haproxy+: haproxy },
  // Installation of certmananger. This value replaces `certmanager.install` to allow certmanager schema validation to pass. See dependencies in Chart.yaml for current version
  //
  // Default: `true`
  withInstallCertmanager(installCertmanager): { installCertmanager: installCertmanager },
  // https://docs.gitlab.com/charts/charts/nginx/ https://docs.gitlab.com/charts/architecture/decisions#nginx-ingress Installation & configuration of charts/ingress-nginx:
  withNginxIngress(nginxIngress): { 'nginx-ingress': nginxIngress },
  // Ingress controller to handle requests forwarded from other Geo sites. Configuration differences compared to the main nginx ingress:
  withNginxIngressGeo(nginxIngressGeo): { 'nginx-ingress-geo': nginxIngressGeo },
  // Ingress controller to handle requests forwarded from other Geo sites. Configuration differences compared to the main nginx ingress:
  //
  // **Note:** This function merges passed data with existing values
  withNginxIngressGeoMixin(nginxIngressGeo): { 'nginx-ingress-geo'+: nginxIngressGeo },
  // https://docs.gitlab.com/charts/charts/nginx/ https://docs.gitlab.com/charts/architecture/decisions#nginx-ingress Installation & configuration of charts/ingress-nginx:
  //
  // **Note:** This function merges passed data with existing values
  withNginxIngressMixin(nginxIngress): { 'nginx-ingress'+: nginxIngress },
  // Installation & configuration of OpenBao
  withOpenbao(openbao): { openbao: openbao },
  // Installation & configuration of OpenBao
  //
  // **Note:** This function merges passed data with existing values
  withOpenbaoMixin(openbao): { openbao+: openbao },
  // Installation & configuration of stable/prometheus See dependencies in Chart.yaml for current version
  withPrometheus(prometheus): { prometheus: prometheus },
  // Installation & configuration of stable/prometheus See dependencies in Chart.yaml for current version
  //
  // **Note:** This function merges passed data with existing values
  withPrometheusMixin(prometheus): { prometheus+: prometheus },
  // Values of the `registry` subchart.
  withRegistry(registry): { registry: registry },
  // Values of the `registry` subchart.
  //
  // **Note:** This function merges passed data with existing values
  withRegistryMixin(registry): { registry+: registry },
  // Automatic shared secret generation https://docs.gitlab.com/charts/installation/secrets https://docs.gitlab.com/charts/charts/shared-secrets/
  withSharedSecrets(sharedSecrets): { 'shared-secrets': sharedSecrets },
  // Automatic shared secret generation https://docs.gitlab.com/charts/installation/secrets https://docs.gitlab.com/charts/charts/shared-secrets/
  //
  // **Note:** This function merges passed data with existing values
  withSharedSecretsMixin(sharedSecrets): { 'shared-secrets'+: sharedSecrets },
  withTraefik(traefik): { traefik: traefik },
  // **Note:** This function merges passed data with existing values
  withTraefikMixin(traefik): { traefik+: traefik },
  withUpgradeCheck(upgradeCheck): { upgradeCheck: upgradeCheck },
  // **Note:** This function merges passed data with existing values
  withUpgradeCheckMixin(upgradeCheck): { upgradeCheck+: upgradeCheck },
}
