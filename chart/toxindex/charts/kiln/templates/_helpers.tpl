{{- define "kiln.labels" -}}
{{- include "toxindex.labels" (dict "name" .name "release" .release "partOf" "kiln" "component" .component) -}}
{{- end }}

{{- define "kiln.selectorLabels" -}}
{{- include "toxindex.selectorLabels" (dict "name" .name) -}}
{{- end }}
