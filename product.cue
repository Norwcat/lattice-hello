package components

platform: {
	function: "hello"
	expose:   [{service: instance.component, port: 8080, path: "/", to: "public"}]
	secrets:  []
	images:   ["app"]
	timeout:  "1m"
}
