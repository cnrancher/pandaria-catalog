{{- define "kopilot.s3.check" -}}
{{- if and (not .Values.s3.externalEndpoint) (not .Values.rustfs.deploy) }}
{{- fail "s3.externalEndpoint is empty, so Kopilot connects to the built-in RustFS and rustfs.deploy must be true" }}
{{- end }}
{{- if .Values.rustfs.deploy }}
{{- if or (ne .Values.s3.accessKey .Values.rustfs.secret.rustfs.access_key) (ne .Values.s3.secretKey .Values.rustfs.secret.rustfs.secret_key) }}
{{- fail "rustfs.secret.rustfs.access_key and secret_key must match s3.accessKey and s3.secretKey" }}
{{- end }}
{{- end }}
{{- end -}}
