package components

inputs:           #Inputs & {files: close({})}
selectedInstance: inputs.instance
_web:             #Web & {"inputs": inputs}
let labels = _web.labels

bundle: [_web.service, {
	apiVersion: "apps/v1"
	kind:       "Deployment"
	metadata:   {name: inputs.instance.component, namespace: inputs.namespace}
	spec: {
		replicas: 1
		strategy: type:        "Recreate"
		selector: matchLabels: labels
		template: {
			metadata: "labels": labels
			spec: {
				automountServiceAccountToken: false
				enableServiceLinks:           false
				securityContext:              #PodSecurity
				containers: [{
					name:    "hello"
					image:   inputs.images.app
					command: ["/nodejs/bin/node", "/app/main.ts"]
					env:     [{name: "GREETING", value: inputs.instance.greeting}]
					ports:   [{name: "http", containerPort: 8080}]
					readinessProbe: httpGet: {path: "/health", port: "http"}
					resources:       {requests: {cpu: "10m", memory: "32Mi"}, limits: memory: "128Mi"}
					securityContext: #Hardened
				}]
			}
		}
	}
}]
