apiVersion: argoproj.io/v1alpha1
kind: AppProject
metadata:
  name: ai-cp2-12-sun
  namespace: argocd
spec:
  description: ai-cp2-12-sun EKS Auto Mode WEB/WAS project

  sourceRepos:
    - "__CD_REPO_URL__"

  destinations:
    - namespace: ai-cp2-12-sun
      server: https://kubernetes.default.svc

  clusterResourceWhitelist:
    - group: ""
      kind: Namespace
    - group: eks.amazonaws.com
      kind: IngressClassParams
    - group: networking.k8s.io
      kind: IngressClass

  namespaceResourceWhitelist:
    - group: "*"
      kind: "*"

  orphanedResources:
    warn: true
    ignore:
      - kind: Secret
        name: rds-secret
