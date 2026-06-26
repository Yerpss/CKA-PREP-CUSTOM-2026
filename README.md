# CKA Practice — Custom Edition 2026

Hands-on CKA (Certified Kubernetes Administrator) practice labs. This set is an
**independent collection of original exercises** structured like the popular
CKA-PREP labs, but every scenario is different. It covers all five CKA exam
domains: Storage, Troubleshooting, Workloads & Scheduling, Cluster Architecture,
and Services & Networking.

> **Note:** This is a living repo and may contain rough edges. If a lab setup or
> validation script misbehaves, open an issue.

Each question lives in its own folder with bash files:

* `LabSetUp.bash`   — sets up the starting environment for the question.
* `Questions.bash`  — the scenario/task text (plus a reference docs link).
* `SolutionNotes.bash` — a step-by-step solution when you need a hint.
* `validate.bash`   — automated checks to confirm your solution is correct.
* `cleanup.bash`    — removes the resources created during the question.

---

## How to Use

1. Launch the [Killercoda CKA playground](https://killercoda.com/cka) or your own cluster.
2. Clone this repo inside the environment:

   ```
   git clone https://github.com/Yerpss/CKA-PREP-CUSTOM-2026.git ~/CKA-PREP-CUSTOM-2026
   cd ~/CKA-PREP-CUSTOM-2026
   ```
3. Run a question setup by number:

   ```
   scripts/run-question.sh 5
   ```
4. Work through the task, then consult `SolutionNotes.bash` if you need help.
5. Validate your solution:

   ```
   scripts/validate-question.sh 5
   ```
6. Clean up resources when done:

   ```
   scripts/cleanup-question.sh 5
   ```

---

## Validating Your Solutions

Each question has a `validate.bash` script that runs automated checks against
your cluster. Output is `PASS` / `FAIL` per check, with a final score summary.

```
# By number
scripts/validate-question.sh 5

# By directory name
scripts/validate-question.sh Question-5-Init-Container

# All questions
scripts/validate-question.sh all
```

Exit code is `0` if all checks pass, non-zero otherwise.

---

## Available Questions

| #  | Topic                              | Exam Domain                    | Reference |
|----|------------------------------------|--------------------------------|-----------|
| 1  | RBAC — SA, Role, RoleBinding       | Cluster Architecture           | https://kubernetes.io/docs/reference/access-authn-authz/rbac/ |
| 2  | Deployment Rolling Update & Rollback | Workloads & Scheduling       | https://kubernetes.io/docs/concepts/workloads/controllers/deployment/ |
| 3  | ConfigMap & Secret injection       | Workloads & Scheduling         | https://kubernetes.io/docs/concepts/configuration/configmap/ |
| 4  | CronJob                            | Workloads & Scheduling         | https://kubernetes.io/docs/concepts/workloads/controllers/cron-jobs/ |
| 5  | Init Container                     | Workloads & Scheduling         | https://kubernetes.io/docs/concepts/workloads/pods/init-containers/ |
| 6  | Node Maintenance (cordon/drain)    | Cluster Architecture           | https://kubernetes.io/docs/tasks/administer-cluster/safely-drain-node/ |
| 7  | etcd Backup & Restore              | Cluster Architecture           | https://kubernetes.io/docs/tasks/administer-cluster/configure-upgrade-etcd/ |
| 8  | Static Pod                         | Cluster Architecture           | https://kubernetes.io/docs/tasks/configure-pod-container/static-pod/ |
| 9  | Local PersistentVolume + PVC       | Storage                        | https://kubernetes.io/docs/concepts/storage/persistent-volumes/ |
| 10 | DNS / CoreDNS Resolution           | Services & Networking          | https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/ |
| 11 | NetworkPolicy default-deny + allow | Services & Networking          | https://kubernetes.io/docs/concepts/services-networking/network-policies/ |
| 12 | Service & Endpoints Debugging      | Troubleshooting                | https://kubernetes.io/docs/concepts/services-networking/service/ |
| 13 | ResourceQuota & LimitRange         | Cluster Architecture           | https://kubernetes.io/docs/concepts/policy/resource-quotas/ |
| 14 | Scheduling — Node Affinity         | Workloads & Scheduling         | https://kubernetes.io/docs/tasks/configure-pod-container/assign-pods-nodes-using-node-affinity/ |
| 15 | Ingress — Path-Based Routing       | Services & Networking          | https://kubernetes.io/docs/concepts/services-networking/ingress/ |

---

## License & Attribution

Original exercises. Structure inspired by community CKA-PREP labs. Provided as-is
for study purposes; not affiliated with the Linux Foundation or CNCF.
