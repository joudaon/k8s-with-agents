# Kubernetes con agentes

Este repositorio reúne entornos locales de prueba para desplegar agentes de IA sobre Kubernetes con [kind](https://kind.sigs.k8s.io/) y Helm:

- **kagent**: despliegue de kagent en un clúster kind.
- **HolmesGPT + Ollama**: HolmesGPT conectado a un modelo local servido por Ollama.

## Requisitos

- Docker
- kind
- kubectl
- Helm 3
- Acceso a Internet para descargar imágenes y charts

## Importante: los scripts eliminan clústeres kind

Los scripts `setup.sh` y `delete.sh` de ambos directorios ejecutan `kind delete clusters -A`. Esto elimina **todos** los clústeres kind de la máquina, no solo el clúster de este proyecto. Además, ejecutar el setup de uno elimina cualquier clúster creado por el otro.

Antes de ejecutar un script, revisa qué clústeres tienes:

```bash
kind get clusters
```

No ejecutes estos scripts si tienes clústeres kind que quieras conservar.

## kagent

El clúster se define en [`kagent/kagent.yaml`](./kagent/kagent.yaml). Usa la imagen `kindest/node:v1.37.0` y publica los puertos 8080 y 8443 del host.

Para crear el clúster e instalar kagent:

```bash
cd kagent
./setup.sh
```

El script instala los charts de kagent en el namespace `kagent`. La instalación requiere las herramientas indicadas arriba.

## HolmesGPT con Ollama

El clúster se define en [`holmesgpt/clusters/holmesgpt.yaml`](./holmesgpt/clusters/holmesgpt.yaml). El setup instala Ollama en el namespace `ollama` y HolmesGPT en `holmesgpt`, usando [`holmesgpt/values.yaml`](./holmesgpt/values.yaml) para configurar el proveedor.

Para crear el clúster e instalar ambos charts:

```bash
cd holmesgpt
./setup.sh
```

El archivo de valores apunta al Service `ollama` del namespace `ollama`. El setup despliega Ollama, pero debes descargar el modelo configurado (`llama3`) antes de usar HolmesGPT:

```bash
kubectl config use-context kind-holmesgpt
kubectl get pods -n ollama
kubectl exec -n ollama NOMBRE_DEL_POD -- ollama pull llama3
```

Reemplaza `NOMBRE_DEL_POD` por el nombre que muestra `kubectl get pods`.

Ollama está marcado como experimental por HolmesGPT y la calidad de las llamadas a herramientas depende del modelo. Consulta la [guía de Ollama de HolmesGPT](https://holmesgpt.dev/latest/ai-providers/ollama/) y usa un modelo compatible con tool calling.

Para acceder al API local de HolmesGPT:

```bash
kubectl port-forward -n holmesgpt svc/holmes-holmes 8080:80
```

En otra terminal, puedes probarlo con:

```bash
curl -X POST http://localhost:8080/api/chat \
  -H "Content-Type: application/json" \
  -d '{"ask":"¿Qué pods están fallando?","model":"ollama-llama3"}'
```

## Eliminar un clúster concreto

Los scripts `delete.sh` eliminan todos los clústeres kind. Para eliminar solo uno, usa el nombre del clúster:

```bash
kind delete cluster --name holmesgpt
# O:
kind delete cluster --name kagent
```
