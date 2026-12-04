* I created a restApi on k3 with postgrest and postgres. I used ingress, autoscaling and persistent storage.

* The flow: curl → F5 Ingress → api Service → PostgREST pods (HPA 2–5) → postgres Service → Postgres (PVC)

* commands i ran:
  - curl -H "Host: api.lab" localhost:8080/notes
  - [{"id":1,"note":"first note","created_at":"2026-12-04T06:42:41.749237"},
  - {"id":2,"note":"second note","created_at":"2026-12-04T06:42:41.749237"}]

  - 
