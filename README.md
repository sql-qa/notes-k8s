* I created a restApi on k3 with postgrest and postgres. I used ingress, autoscaling and persistent storage.

* the flow: curl → F5 Ingress → api Service → PostgREST pods (HPA 2–5) → postgres Service → Postgres (PVC)

* 
