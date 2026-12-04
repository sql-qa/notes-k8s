I created a REST API on k3s with PostgREST and Postgres. I used ingress, autoscaling and persistent storage. Everything runs on my home lab server.

The flow: curl -> F5 Ingress -> api Service -> PostgREST pods (HPA 2-5) -> postgres Service -> Postgres (PVC)

The YAML files are in k8s/ and the schema is in sql/schema.sql. The secrets are not in the repo, I created them from the command line (postgres-secret and api-secret).

To test it I port-forwarded the ingress controller to localhost:8080 and ran:

curl -H "Host: api.lab" localhost:8080/notes

[{"id":1,"note":"first note","created_at":"2026-12-04T06:42:41.749237"}, {"id":2,"note":"second note","created_at":"2026-12-04T06:42:41.749237"}]
