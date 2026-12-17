# Internal web service

Use Helm 3 with a disposable Kubernetes context. Confirm the target with kubectl config current-context. From the repository root run the following.

```bash
helm lint charts/hello
helm template hello charts/hello
helm upgrade --install hello charts/hello -n sandbox --create-namespace --wait --atomic
helm test hello -n sandbox --logs
kubectl -n sandbox port-forward service/hello 8080:80
```

Visit http://localhost:8080 and expect the NGINX welcome page. Stop forwarding with Ctrl+C. Set replicas with --set replicas=2 or override image with a compatible unprivileged image serving HTTP on 8080. The test uses a BusyBox pod to reach the service by DNS.

Use helm history hello -n sandbox to identify a working revision, then helm rollback hello REVISION -n sandbox --wait. Remove the release with helm uninstall hello -n sandbox. The namespace remains.
